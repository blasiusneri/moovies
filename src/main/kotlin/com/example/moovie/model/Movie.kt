package com.example.moovie.model

import jakarta.persistence.*

@Entity
@Table(name = "movies")
class Movie(
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    val id: Long? = null,

    @Column(nullable = false)
    val title: String,

    @Column(length = 1000)
    val description: String? = null,

    @Column(nullable = false)
    val durationMinutes: Int
)
