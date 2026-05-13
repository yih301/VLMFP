(define (problem assembly)
  (:domain assembly)

  (:objects
    blue gray purple red
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (is-upright gray)
    (is-upright purple)
    (is-upright red)
    (not (inserted blue))
    (inserted gray)
    (inserted purple)
    (inserted red)

    (depends-on blue purple)
    (depends-on blue purple)
    (depends-on gray blue)
    (depends-on gray blue)
    (depends-on red purple)
    (depends-on red purple)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted gray)
      (inserted purple)
      (inserted red)
    )
  )
)
