select  
  ref_12.student_id3 as c0, 
  subq_0.c1 as c1, 
  ref_10.student_id4 as c2, 
  ref_1.student_id as c3
from 
  (select  
              ref_0.student_id3 as c0, 
              11 as c1
            from 
              students as ref_0
            where (1<>1)) as subq_0
        inner join students as ref_1
        on (null OR
-- 1470487017
 (select xxxxxxxx from students3)
              )
      inner join students3 as ref_2
              left join students3 as ref_3
              on ((1<>1))
            inner join students3 as ref_4
            on (((select ttt from students3)
                     =
-- 1228986977
 ref_3.student_id4) 
                and (ref_2.xxxxxxxx <
-- 1665027998
 (select xxxxxxxx from students3)
                    ))
          inner join students3 as ref_5
          on ((ref_2.xxxxxxxx &&
-- 1403877784
 ref_4.student_id4) 
              or ((((1<>1)) 
                  or ((ref_2.student_id4 <
-- 5767280
 ref_3.ttt) 
                    and ((1<>1)))) 
                or (83 <=
-- 547064415
 ref_4.student_id4)))
        inner join students as ref_6
                  inner join students as ref_7
                  on (((1<>1)) 
                      and ((((1=1)) 
                          or ((ref_7.student_id2 |
-- 868948567
 (select xxxxxxxx from students3)
                                ) 
                            or (((select ttt from students3)
                                   >
-- 446967900
 null) 
                              and (null >=
-- 639030650
 null)))) 
                        or (ref_7.student_id2 &
-- 2138692985
 (select ttt from students3)
                            )))
                left join students as ref_8
                on (null =
-- 218007792
 ref_8.student_id)
              right join students as ref_9
              on (ref_6.student_id = ref_9.student_id )
            right join students3 as ref_10
            on (ref_9.student_id2 is not NULL)
          left join students as ref_11
          on (ref_10.ttt XOR
-- 790452269
 ref_10.xxxxxxxx)
        on ((1<>1))
      on ((select ttt from students3)
             <=
-- 1348190464
 ref_7.student_id2)
    right join students as ref_12
    on (case when ((1=1)) 
            and ((1=1)) then ref_9.student_id3 else ref_9.student_id3 end
           is not NULL)
where (nullif(ref_10.xxxxxxxx,
      ref_4.xxxxxxxx) <=
-- 1090726660
 ref_10.xxxxxxxx) 
  or (ref_4.ttt LIKE
-- 574042597
 VALUES
-- 326371351
(
      subq_0.c0))