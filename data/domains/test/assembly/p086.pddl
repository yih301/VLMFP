(define (problem assembly)
  (:domain assembly)

  (:objects
    gray orange purple
  )

  (:init
    (arm-empty)

    (is-upright gray)
    (is-upright orange)
    (is-upright purple)
    (inserted gray)
    (not (inserted orange))
    (not (inserted purple))

    (depends-on orange gray)
    (depends-on orange gray)
    (depends-on purple gray)
    (depends-on purple gray)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted gray)
      (inserted orange)
      (inserted purple)
    )
  )
)
