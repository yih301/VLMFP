(define (problem assembly)
  (:domain assembly)

  (:objects
    blue gray red
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (is-upright gray)
    (is-upright red)
    (not (inserted blue))
    (not (inserted gray))
    (inserted red)

    (depends-on blue red)
    (depends-on blue red)
    (depends-on gray red)
    (depends-on gray red)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted gray)
      (inserted red)
    )
  )
)
