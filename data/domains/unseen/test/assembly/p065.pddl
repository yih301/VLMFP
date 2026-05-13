(define (problem assembly)
  (:domain assembly)

  (:objects
    green pink purple red
  )

  (:init
    (arm-empty)

    (is-upright green)
    (is-upright pink)
    (is-upright purple)
    (is-upright red)
    (inserted green)
    (inserted pink)
    (not (inserted purple))
    (inserted red)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted green)
      (inserted pink)
      (inserted purple)
      (inserted red)
    )
  )
)
