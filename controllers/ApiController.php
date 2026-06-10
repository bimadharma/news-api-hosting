<?php

namespace app\controllers;

use Yii;
use yii\web\Controller;
use yii\web\Response;
use yii\data\Pagination;
use yii\filters\Cors;
use yii\web\NotFoundHttpException;
use app\models\News;

class ApiController extends Controller
{
    

    public function behaviors()
    {
        $behaviors = parent::behaviors();
        
        unset($behaviors['authenticator']);
        
        
        $behaviors['corsFilter'] = [
            'class' => Cors::class,
           
            'cors' => [
                'Origin' => ['*'], 
                'Access-Control-Request-Method' => ['GET', 'OPTIONS'],
                'Access-Control-Request-Headers' => ['*'],
                'Access-Control-Allow-Credentials' => true,
            ],
        ];
        
        return $behaviors;
    }
    /**
     * Set format respon menjadi JSON.
     */
    public function init()
    {
        parent::init();
        Yii::$app->response->format = Response::FORMAT_JSON;
    }

    /**
     * Endpoint standar: /index.php?r=api/news-view&slug=judul-berita
     */
    public function actionNewsView($slug)
    {
        
        $news = News::findOne(['slug' => $slug]);

        
        if (!$news) {
            throw new NotFoundHttpException('Berita tidak ditemukan.');
        }

        $responseData = $news->toArray();

        
        if ($news->img_path) {
            $responseData['image_url'] = Yii::$app->request->hostInfo . Yii::$app->request->baseUrl . '/' . $news->img_path;
        } else {
            $responseData['image_url'] = null;
        }

        return $responseData;
    }

    
    public function actionAllNews()
    {
        $query = News::find();

        $query->select([
            'id', 'title', 'slug', 'author', 'created_at', 
            'category', 'img_path' 
        ]);

        $query->orderBy(['created_at' => SORT_DESC]);

        
        $countQuery = clone $query;
        $pages = new Pagination([
            'totalCount' => $countQuery->count(),
            'defaultPageSize' => 6, 
        ]);

        
        $newsList = $query->offset($pages->offset)
            ->limit($pages->limit)
            ->all();

        
        $responseData = [
            'status' => 'success',
            'pagination' => [
                'total_count' => $pages->totalCount,
                'page_count' => $pages->getPageCount(),
                'current_page' => $pages->getPage() + 1, 
                'per_page' => $pages->pageSize,
            ],
            'data' => []
        ];

        foreach ($newsList as $news) {
            
            $item = $news->toArray();

            
            if ($news->img_path) {
                $item['image_url'] = Yii::$app->request->hostInfo . Yii::$app->request->baseUrl . '/' . $news->img_path;
            } else {
                $item['image_url'] = null; 
            }

            $responseData['data'][] = $item;
        }

        return $responseData;
    }
}