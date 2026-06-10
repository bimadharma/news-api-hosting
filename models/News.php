<?php

namespace app\models;

use Yii;

/**
 * This is the model class for table "news".
 *
 * @property int $id
 * @property string $title
 * @property string $slug
 * @property string $content
 * @property string $author
 * @property string|null $created_at
 * @property string|null $category
 * @property string|null $img_path
 */
class News extends \yii\db\ActiveRecord
{


    /**
     * {@inheritdoc}
     */
    public static function tableName()
    {
        return 'news';
    }

    /**
     * {@inheritdoc}
     */
    public function rules()
    {
        return [
            [['category', 'img_path'], 'default', 'value' => null],
            [['title', 'slug', 'content', 'author'], 'required'],
            [['content'], 'string'],
            [['created_at'], 'safe'],
            [['title', 'slug', 'author', 'category', 'img_path'], 'string', 'max' => 255],
            [['slug'], 'unique'],
        ];
    }

    /**
     * {@inheritdoc}
     */
    public function attributeLabels()
    {
        return [
            'id' => 'ID',
            'title' => 'Title',
            'slug' => 'Slug',
            'content' => 'Content',
            'author' => 'Author',
            'created_at' => 'Created At',
            'category' => 'Category',
            'img_path' => 'Img Path',
        ];
    }

}
