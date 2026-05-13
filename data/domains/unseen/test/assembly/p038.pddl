(define (problem assembly)
  (:domain assembly)

  (:objects
    blue gray green pink
  )

  (:init
    (arm-empty)

    (not (is-upright blue))
    (is-upright gray)
    (is-upright green)
    (is-upright pink)
    (not (inserted blue))
    (inserted gray)
    (inserted green)
    (inserted pink)

    (depends-on blue gray)
    (depends-on blue gray)
    (depends-on pink blue)
    (depends-on pink blue)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted gray)
      (inserted green)
      (inserted pink)
    )
  )
)
