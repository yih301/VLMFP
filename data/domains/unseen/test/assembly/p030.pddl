(define (problem assembly)
  (:domain assembly)

  (:objects
    brown gray orange pink purple
  )

  (:init
    (arm-empty)

    (is-upright brown)
    (is-upright gray)
    (is-upright orange)
    (is-upright pink)
    (is-upright purple)
    (not (inserted brown))
    (inserted gray)
    (inserted orange)
    (inserted pink)
    (inserted purple)

    (depends-on orange gray)
    (depends-on orange gray)
    (depends-on pink gray)
    (depends-on pink gray)
    (depends-on purple pink)
    (depends-on purple pink)
    (depends-on brown gray)
    (depends-on brown gray)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted brown)
      (inserted gray)
      (inserted orange)
      (inserted pink)
      (inserted purple)
    )
  )
)
