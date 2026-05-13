(define (problem assembly)
  (:domain assembly)

  (:objects
    brown gray pink purple yellow
  )

  (:init
    (arm-empty)

    (is-upright brown)
    (is-upright gray)
    (is-upright pink)
    (is-upright purple)
    (not (is-upright yellow))
    (inserted brown)
    (inserted gray)
    (inserted pink)
    (inserted purple)
    (not (inserted yellow))

    (depends-on brown gray)
    (depends-on brown gray)
    (depends-on pink gray)
    (depends-on pink gray)
    (depends-on yellow gray)
    (depends-on yellow gray)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted brown)
      (inserted gray)
      (inserted pink)
      (inserted purple)
      (inserted yellow)
    )
  )
)
