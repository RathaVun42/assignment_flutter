<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Brand extends Model
{
    protected $fillable = [
        'id',
        'name',
        'logo',
        'created_at',
        'updated_at',
        'description',
    ];

    public function phones()
    {
        return $this->hasMany(Phone::class);
    }

    public function categories()
    {
        return $this->hasMany(Category::class);
    }
}