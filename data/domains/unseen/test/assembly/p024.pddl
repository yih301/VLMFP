(define (problem assembly)
  (:domain assembly)

  (:objects
    brown gray pink yellow
  )

  (:init
    (arm-empty)

    (not (is-upright brown))
    (is-upright gray)
    (is-upright pink)
    (is-upright yellow)
    (not (inserted brown))
    (inserted gray)
    (inserted pink)
    (inserted yellow)

    (depends-on brown pink)
    (depends-on brown pink)
    (depends-on pink yellow)
    (depends-on pink yellow)
    (depends-on gray brown)
    (depends-on gray brown)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted brown)
      (inserted gray)
      (inserted pink)
      (inserted yellow)
    )
  )
)
