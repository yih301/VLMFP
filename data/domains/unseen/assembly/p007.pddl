(define (problem assembly)
  (:domain assembly)

  (:objects
    brown gray green orange purple yellow
  )

  (:init
    (arm-empty)

    (is-upright brown)
    (is-upright gray)
    (is-upright green)
    (is-upright orange)
    (not (is-upright purple))
    (is-upright yellow)
    (inserted brown)
    (not (inserted gray))
    (not (inserted green))
    (not (inserted orange))
    (not (inserted purple))
    (not (inserted yellow))

    (depends-on orange green)
    (depends-on orange green)
    (depends-on yellow orange)
    (depends-on yellow orange)
    (depends-on brown orange)
    (depends-on brown orange)
    (depends-on gray yellow)
    (depends-on gray yellow)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted brown)
      (inserted gray)
      (inserted green)
      (inserted orange)
      (inserted purple)
      (inserted yellow)
    )
  )
)
