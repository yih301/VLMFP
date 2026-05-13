(define (problem assembly)
  (:domain assembly)

  (:objects
    blue gray purple red yellow
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (is-upright gray)
    (not (is-upright purple))
    (not (is-upright red))
    (is-upright yellow)
    (inserted blue)
    (inserted gray)
    (not (inserted purple))
    (not (inserted red))
    (not (inserted yellow))

    (depends-on gray blue)
    (depends-on gray blue)
    (depends-on purple blue)
    (depends-on purple blue)
    (depends-on red blue)
    (depends-on red blue)
    (depends-on yellow blue)
    (depends-on yellow blue)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted gray)
      (inserted purple)
      (inserted red)
      (inserted yellow)
    )
  )
)
