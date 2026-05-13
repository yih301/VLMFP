(define (problem assembly)
  (:domain assembly)

  (:objects
    blue gray pink purple red
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (is-upright gray)
    (is-upright pink)
    (is-upright purple)
    (is-upright red)
    (not (inserted blue))
    (inserted gray)
    (inserted pink)
    (inserted purple)
    (inserted red)

    (depends-on blue purple)
    (depends-on blue purple)
    (depends-on gray purple)
    (depends-on gray purple)
    (depends-on purple pink)
    (depends-on purple pink)
    (depends-on red pink)
    (depends-on red pink)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted gray)
      (inserted pink)
      (inserted purple)
      (inserted red)
    )
  )
)
