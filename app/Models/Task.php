<?php

// namespace App\Models;

// use Illuminate\Database\Eloquent\Factories\HasFactory;
// use Illuminate\Database\Eloquent\Model;

// class Task extends Model
// {
//     use HasFactory;
// }
namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Task extends Model
{
//`$fillable` autorise Laravel à créer une tâche
    protected $fillable = [
        'title',
        'description',
        'status',
        'priority',
        'due_date',
        'user_id'
    ];

// une tâche appartient à un utilisateur donc on fait : 
    public function user()
    {
        return $this->belongsTo(User::class);
    }
}
