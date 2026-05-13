(define (problem assembly)
  (:domain assembly)

  (:objects
    blue orange pink purple red
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (not (is-upright orange))
    (is-upright pink)
    (not (is-upright purple))
    (is-upright red)
    (not (inserted blue))
    (not (inserted orange))
    (inserted pink)
    (not (inserted purple))
    (inserted red)

    (depends-on orange pink)
    (depends-on orange pink)
    (depends-on blue red)
    (depends-on blue red)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted orange)
      (inserted pink)
      (inserted purple)
      (inserted red)
    )
  )
)
