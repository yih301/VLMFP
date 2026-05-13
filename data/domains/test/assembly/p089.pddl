(define (problem assembly)
  (:domain assembly)

  (:objects
    gray orange pink purple yellow
  )

  (:init
    (arm-empty)

    (is-upright gray)
    (is-upright orange)
    (not (is-upright pink))
    (is-upright purple)
    (not (is-upright yellow))
    (not (inserted gray))
    (inserted orange)
    (not (inserted pink))
    (inserted purple)
    (not (inserted yellow))

    (depends-on orange pink)
    (depends-on orange pink)
    (depends-on purple pink)
    (depends-on purple pink)
    (depends-on yellow purple)
    (depends-on yellow purple)
    (depends-on gray purple)
    (depends-on gray purple)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted gray)
      (inserted orange)
      (inserted pink)
      (inserted purple)
      (inserted yellow)
    )
  )
)
