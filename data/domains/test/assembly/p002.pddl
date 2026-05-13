(define (problem assembly)
  (:domain assembly)

  (:objects
    brown gray pink purple red yellow
  )

  (:init
    (arm-empty)

    (is-upright brown)
    (not (is-upright gray))
    (is-upright pink)
    (not (is-upright purple))
    (not (is-upright red))
    (is-upright yellow)
    (inserted brown)
    (not (inserted gray))
    (inserted pink)
    (not (inserted purple))
    (not (inserted red))
    (inserted yellow)

    (depends-on brown pink)
    (depends-on brown pink)
    (depends-on gray brown)
    (depends-on gray brown)
    (depends-on purple pink)
    (depends-on purple pink)
    (depends-on red gray)
    (depends-on red gray)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted brown)
      (inserted gray)
      (inserted pink)
      (inserted purple)
      (inserted red)
      (inserted yellow)
    )
  )
)
