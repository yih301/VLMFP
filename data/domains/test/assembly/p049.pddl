(define (problem assembly)
  (:domain assembly)

  (:objects
    blue gray orange pink red
  )

  (:init
    (arm-empty)

    (not (is-upright blue))
    (is-upright gray)
    (not (is-upright orange))
    (is-upright pink)
    (is-upright red)
    (not (inserted blue))
    (not (inserted gray))
    (not (inserted orange))
    (inserted pink)
    (inserted red)

    (depends-on blue pink)
    (depends-on blue pink)
    (depends-on orange red)
    (depends-on orange red)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted gray)
      (inserted orange)
      (inserted pink)
      (inserted red)
    )
  )
)
