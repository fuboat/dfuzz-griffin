select  
  subq_0.c2 as c0, 
  ref_6.student_id2 as c1
from 
  students as ref_0
      left join students3 as ref_1
        left join students as ref_2
            inner join students3 as ref_3
              left join students as ref_4
              on (ref_3.ttt AND
-- 1708899706
 ref_3.ttt)
            on (ref_3.ttt =
-- 29688652
 ref_3.ttt)
          inner join students3 as ref_5
              left join students as ref_6
              on (((((EXISTS (
                          select  
                              ref_5.student_id4 as c0, 
                              ref_7.student_id3 as c1, 
                              ref_5.ttt as c2, 
                              ref_5.xxxxxxxx as c3, 
                              ref_5.student_id4 as c4, 
                              ref_6.student_id2 as c5, 
                              ref_7.student_id as c6, 
                              ref_5.ttt as c7
                            from 
                              students as ref_7
                            where (1<>1))) 
                        or ((ref_5.xxxxxxxx >
-- 1976841203
 10) 
                          and ((null >=
-- 326127904
 ref_5.xxxxxxxx) 
                            and ((1=1))))) 
                      and (ref_6.student_id is not NULL)) 
                    and ((ref_5.xxxxxxxx >=
-- 1756447815
 ref_5.ttt) 
                      or (ref_6.student_id *
-- 346585757
 ref_5.ttt))) 
                  and ((1=1)))
            left join students as ref_8
            on (ref_8.student_id3 *
-- 1388337814
 ref_8.student_id2)
          on (ref_5.xxxxxxxx >
-- 1515913818
 ref_3.xxxxxxxx)
        on (ref_1.student_id4 = ref_5.student_id4 )
      on (mod
-- 511947645
(
            ref_3.xxxxxxxx,
            ref_8.student_id3) *
-- 1987631206
 ref_5.ttt)
    right join (select  
          ref_9.student_id as c0, 
          ref_9.student_id as c1, 
          ref_9.student_id2 as c2, 
          ref_9.student_id2 as c3, 
          ref_9.student_id2 as c4, 
          ref_9.student_id3 as c5, 
          (select xxxxxxxx from students3)
             as c6
        from 
          students as ref_9
        where null <
-- 1646379219
 null) as subq_0
    on ((1=1))
where ref_5.ttt XOR
-- 33711669
 VALUES
-- 1547949666
(
    ref_3.ttt)