(define (problem assembly)
  (:domain assembly)

  (:objects
    brown gray orange pink purple
  )

  (:init
    (arm-empty)

    (is-upright brown)
    (not (is-upright gray))
    (is-upright orange)
    (not (is-upright pink))
    (is-upright purple)
    (inserted brown)
    (not (inserted gray))
    (inserted orange)
    (not (inserted pink))
    (not (inserted purple))

    (depends-on brown orange)
    (depends-on brown orange)
    (depends-on gray brown)
    (depends-on gray brown)
    (depends-on pink orange)
    (depends-on pink orange)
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
