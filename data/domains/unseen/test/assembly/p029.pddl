(define (problem assembly)
  (:domain assembly)

  (:objects
    blue pink purple red
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (is-upright pink)
    (is-upright purple)
    (is-upright red)
    (inserted blue)
    (inserted pink)
    (inserted purple)
    (not (inserted red))

    (depends-on pink blue)
    (depends-on pink blue)
    (depends-on purple pink)
    (depends-on purple pink)
    (depends-on red pink)
    (depends-on red pink)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted pink)
      (inserted purple)
      (inserted red)
    )
  )
)
