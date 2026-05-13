(define (problem assembly)
  (:domain assembly)

  (:objects
    brown gray green pink purple yellow
  )

  (:init
    (arm-empty)

    (is-upright brown)
    (is-upright gray)
    (is-upright green)
    (not (is-upright pink))
    (is-upright purple)
    (not (is-upright yellow))
    (not (inserted brown))
    (not (inserted gray))
    (inserted green)
    (not (inserted pink))
    (not (inserted purple))
    (not (inserted yellow))

    (depends-on brown pink)
    (depends-on brown pink)
    (depends-on purple brown)
    (depends-on purple brown)
    (depends-on green purple)
    (depends-on green purple)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted brown)
      (inserted gray)
      (inserted green)
      (inserted pink)
      (inserted purple)
      (inserted yellow)
    )
  )
)
