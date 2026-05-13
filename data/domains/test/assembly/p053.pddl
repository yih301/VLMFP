(define (problem assembly)
  (:domain assembly)

  (:objects
    blue brown gray orange purple yellow
  )

  (:init
    (arm-empty)

    (not (is-upright blue))
    (not (is-upright brown))
    (is-upright gray)
    (is-upright orange)
    (is-upright purple)
    (not (is-upright yellow))
    (not (inserted blue))
    (not (inserted brown))
    (inserted gray)
    (not (inserted orange))
    (not (inserted purple))
    (not (inserted yellow))

    (depends-on blue brown)
    (depends-on blue brown)
    (depends-on brown gray)
    (depends-on brown gray)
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
