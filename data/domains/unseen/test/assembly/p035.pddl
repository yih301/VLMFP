(define (problem assembly)
  (:domain assembly)

  (:objects
    brown green pink purple red yellow
  )

  (:init
    (arm-empty)

    (is-upright brown)
    (is-upright green)
    (not (is-upright pink))
    (is-upright purple)
    (not (is-upright red))
    (not (is-upright yellow))
    (not (inserted brown))
    (inserted green)
    (not (inserted pink))
    (not (inserted purple))
    (not (inserted red))
    (not (inserted yellow))

    (depends-on pink red)
    (depends-on pink red)
    (depends-on purple red)
    (depends-on purple red)
    (depends-on yellow purple)
    (depends-on yellow purple)
    (depends-on brown pink)
    (depends-on brown pink)
    (depends-on green yellow)
    (depends-on green yellow)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted brown)
      (inserted green)
      (inserted pink)
      (inserted purple)
      (inserted red)
      (inserted yellow)
    )
  )
)
