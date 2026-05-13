(define (problem assembly)
  (:domain assembly)

  (:objects
    brown gray orange pink
  )

  (:init
    (arm-empty)

    (not (is-upright brown))
    (is-upright gray)
    (is-upright orange)
    (is-upright pink)
    (not (inserted brown))
    (inserted gray)
    (inserted orange)
    (inserted pink)

    (depends-on brown orange)
    (depends-on brown orange)
    (depends-on gray pink)
    (depends-on gray pink)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted brown)
      (inserted gray)
      (inserted orange)
      (inserted pink)
    )
  )
)
