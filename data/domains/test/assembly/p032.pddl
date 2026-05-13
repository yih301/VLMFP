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
    (inserted gray)
    (not (inserted orange))
    (inserted pink)
    (not (inserted red))

    (depends-on gray pink)
    (depends-on gray pink)
    (depends-on orange blue)
    (depends-on orange blue)
    (depends-on red blue)
    (depends-on red blue)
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
