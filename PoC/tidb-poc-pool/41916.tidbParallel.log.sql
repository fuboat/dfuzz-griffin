select  
  ref_5.ttt as c0, 
  ref_1.student_id3 as c1
from 
  students as ref_0
      inner join students as ref_1
          inner join students as ref_2
              left join students3 as ref_3
              on ((((ref_3.ttt =
-- 645482460
 ref_3.ttt) 
                      and ((ref_3.ttt *
-- 1596526311
 null) 
                        or (ref_2.student_id3 OR
-- 146434781
 ref_3.ttt))) 
                    or (ref_3.ttt >
-- 1026868381
 ref_3.xxxxxxxx)) 
                  or (ref_3.xxxxxxxx <>
-- 1609229085
 ref_2.student_id3))
            inner join students3 as ref_4
                left join students3 as ref_5
                on (ref_5.ttt OR
-- 934211620
 ref_4.xxxxxxxx)
              left join students3 as ref_6
              on (ref_6.student_id4 AND
-- 1707278239
 ref_4.xxxxxxxx)
            on (ref_5.ttt XOR
-- 582942377
 ref_4.xxxxxxxx)
          on (ref_1.student_id = ref_3.student_id4 )
        inner join students as ref_7
              right join students as ref_8
                  left join students as ref_9
                  on ((1=1))
                left join students as ref_10
                on (ref_8.student_id3 = ref_10.student_id )
              on (((select ttt from students3)
                       %
-- 202464318
 ref_7.student_id3) 
                  and (((ref_9.student_id2 is NULL) 
                      or (((select ttt from students3)
                             >=
-- 1257396711
 null) 
                        or ((select xxxxxxxx from students3)
                             AND
-- 587159321
 (select xxxxxxxx from students3)
                            ))) 
                    and ((1=1))))
            right join students as ref_11
                inner join students as ref_12
                on (EXISTS (
                    select  
                        (select ttt from students3)
                           as c0, 
                        ref_12.student_id3 as c1
                      from 
                        students as ref_13
                      where null |
-- 1175986831
 null))
              inner join students3 as ref_14
              on (ref_14.xxxxxxxx MOD
-- 344734821
 (select student_id from students)
                    )
            on (((select student_id3 from students)
                     is not NULL) 
                and (EXISTS (
                  select  
                      ref_14.student_id4 as c0, 
                      ref_15.student_id2 as c1, 
                      ref_12.student_id3 as c2, 
                      ref_15.student_id as c3
                    from 
                      students as ref_15
                    where (1<>1))))
          inner join students3 as ref_16
              right join students as ref_17
              on (ref_16.xxxxxxxx OR
-- 2125737233
 ref_16.xxxxxxxx)
            inner join students as ref_18
            on (ref_16.xxxxxxxx >=
-- 905090493
 ref_16.ttt)
          on ((((select student_id from students)
                     %
-- 1327569187
 ref_11.student_id3) 
                and (ref_14.ttt MOD
-- 1205879011
 ref_16.ttt)) 
              or (ref_7.student_id3 is not NULL))
        on ((((1<>1)) 
              or (ref_2.student_id MOD
-- 1878591794
 ref_14.ttt)) 
            or ((ref_8.student_id ^
-- 1539855432
 ref_1.student_id3) 
              and (ref_17.student_id is not NULL)))
      on (ref_4.ttt AND
-- 1655158690
 ref_6.ttt)
    inner join (select  
              ref_19.xxxxxxxx as c0, 
              ref_19.xxxxxxxx as c1, 
              ref_19.student_id4 as c2, 
              53 as c3, 
              ref_19.ttt as c4, 
              ref_19.student_id4 as c5, 
              ref_19.student_id4 as c6, 
              ref_19.student_id4 as c7, 
              ref_19.ttt as c8, 
              ref_19.student_id4 as c9, 
              ref_19.student_id4 as c10, 
              ref_19.xxxxxxxx as c11, 
              ref_19.student_id4 as c12
            from 
              students3 as ref_19
            where (ref_19.student_id4 !=
-- 656615050
 ref_19.student_id4) 
              or ((ref_19.student_id4 LIKE
-- 1871867281
 ref_19.xxxxxxxx) 
                or ((select xxxxxxxx from students3)
                     is not NULL))) as subq_0
        inner join students as ref_20
          right join students3 as ref_21
            left join students as ref_22
            on (ref_22.student_id3 LIKE
-- 1076685912
 ref_22.student_id2)
          on (ref_21.ttt LIKE
-- 907578209
 ref_21.ttt)
        on (subq_0.c1 AND
-- 2071164164
 subq_0.c10)
      inner join students3 as ref_23
      on (subq_0.c5 ^
-- 733377537
 null)
    on (((ref_1.student_id3 OR
-- 146434781
 subq_0.c8) 
          or (ref_5.ttt is NULL)) 
        or ((ref_4.xxxxxxxx >
-- 1413190809
 subq_0.c1) 
          and ((ref_4.xxxxxxxx MOD
-- 1291774134
 ref_6.xxxxxxxx) 
            or (((11 <
-- 2108983020
 ref_23.xxxxxxxx) 
                or (null >
-- 707379697
 ref_14.ttt)) 
              or (ref_6.xxxxxxxx is not NULL)))))
where ref_14.ttt XOR
-- 1423392755
 VALUES
-- 813135238
(
    ref_5.xxxxxxxx)