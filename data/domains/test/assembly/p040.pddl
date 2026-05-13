(define (problem assembly)
  (:domain assembly)

  (:objects
    blue brown gray orange purple yellow
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (is-upright brown)
    (not (is-upright gray))
    (is-upright orange)
    (not (is-upright purple))
    (is-upright yellow)
    (inserted blue)
    (not (inserted brown))
    (not (inserted gray))
    (not (inserted orange))
    (not (inserted purple))
    (not (inserted yellow))

    (depends-on gray purple)
    (depends-on gray purple)
    (depends-on yellow purple)
    (depends-on yellow purple)
    (depends-on blue gray)
    (depends-on blue gray)
    (depends-on brown yellow)
    (depends-on brown yellow)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted brown)
      (inserted gray)
      (inserted orange)
      (inserted purple)
      (inserted yellow)
    )
  )
)
