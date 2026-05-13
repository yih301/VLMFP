(define (problem assembly)
  (:domain assembly)

  (:objects
    orange pink purple red
  )

  (:init
    (arm-empty)

    (is-upright orange)
    (not (is-upright pink))
    (is-upright purple)
    (not (is-upright red))
    (inserted orange)
    (not (inserted pink))
    (not (inserted purple))
    (not (inserted red))

    (depends-on red orange)
    (depends-on red orange)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted orange)
      (inserted pink)
      (inserted purple)
      (inserted red)
    )
  )
)
