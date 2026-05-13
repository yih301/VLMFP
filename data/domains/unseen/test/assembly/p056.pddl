(define (problem assembly)
  (:domain assembly)

  (:objects
    brown gray green pink
  )

  (:init
    (arm-empty)

    (is-upright brown)
    (is-upright gray)
    (not (is-upright green))
    (is-upright pink)
    (inserted brown)
    (inserted gray)
    (not (inserted green))
    (inserted pink)

    (depends-on brown pink)
    (depends-on brown pink)
    (depends-on gray brown)
    (depends-on gray brown)
    (depends-on green pink)
    (depends-on green pink)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted brown)
      (inserted gray)
      (inserted green)
      (inserted pink)
    )
  )
)
