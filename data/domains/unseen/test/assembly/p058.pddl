(define (problem assembly)
  (:domain assembly)

  (:objects
    pink purple red
  )

  (:init
    (arm-empty)

    (is-upright pink)
    (not (is-upright purple))
    (is-upright red)
    (inserted pink)
    (not (inserted purple))
    (inserted red)

    (depends-on purple pink)
    (depends-on purple pink)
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
