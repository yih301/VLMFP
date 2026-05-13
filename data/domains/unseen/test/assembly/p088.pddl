(define (problem assembly)
  (:domain assembly)

  (:objects
    pink purple red
  )

  (:init
    (arm-empty)

    (is-upright pink)
    (is-upright purple)
    (is-upright red)
    (inserted pink)
    (inserted purple)
    (not (inserted red))

    (depends-on purple pink)
    (depends-on purple pink)
    (depends-on red purple)
    (depends-on red purple)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted pink)
      (inserted purple)
      (inserted red)
    )
  )
)
