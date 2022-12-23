select  
  ref_2.ttt as c0, 
  nullif(subq_0.c1,
    ref_10.ttt) as c1, 
  ref_3.student_id as c2
from 
  (select  
              ref_0.xxxxxxxx as c0, 
              ref_0.ttt as c1
            from 
              students3 as ref_0
            where ref_0.student_id4 &&
-- 439515583
 ref_0.xxxxxxxx) as subq_0
        inner join students as ref_1
                left join students3 as ref_2
                on (ref_2.ttt <>
-- 1257860798
 ref_2.ttt)
              right join students as ref_3
              on ((1=1))
            right join students3 as ref_4
              left join students as ref_5
                right join students as ref_6
                  inner join students as ref_7
                  on (((ref_6.student_id2 <>
-- 897347940
 (select ttt from students3)
                            ) 
                        and (ref_7.student_id2 is not NULL)) 
                      or (((ref_6.student_id3 is NULL) 
                          and ((select ttt from students3)
                               =
-- 321245555
 (select xxxxxxxx from students3)
                              )) 
                        or (EXISTS (
                          select  
                              ref_7.student_id as c0, 
                              ref_8.ttt as c1, 
                              ref_6.student_id2 as c2, 
                              ref_7.student_id2 as c3, 
                              ref_7.student_id3 as c4, 
                              ref_7.student_id3 as c5, 
                              ref_8.xxxxxxxx as c6, 
                              5 as c7, 
                              ref_7.student_id as c8, 
                              ref_6.student_id as c9, 
                              ref_6.student_id2 as c10, 
                              ref_8.ttt as c11, 
                              ref_8.student_id4 as c12, 
                              ref_7.student_id2 as c13
                            from 
                              students3 as ref_8
                            where ((ref_8.xxxxxxxx &&
-- 948435492
 ref_8.xxxxxxxx) 
                                and (39 is not NULL)) 
                              or ((1<>1))))))
                on ((1=1))
              on ((((1=1)) 
                    and ((ref_4.xxxxxxxx |
-- 1493680328
 ref_7.student_id) 
                      and (ref_5.student_id &&
-- 626385313
 (select student_id4 from students3)
                          ))) 
                  or ((1<>1)))
            on (EXISTS (
                select  
                    ref_1.student_id as c0
                  from 
                    students3 as ref_9
                  where (1=1)))
          right join students3 as ref_10
          on ((ref_2.xxxxxxxx |
-- 1493680328
 ref_5.student_id2) 
              or (ref_4.xxxxxxxx &
-- 1584469756
 ref_2.ttt))
        on ((ref_7.student_id2 is not NULL) 
            or ((53 is not NULL) 
              and ((subq_0.c1 /
-- 772935702
 null) 
                or (ref_4.xxxxxxxx |
-- 1493680328
 ref_6.student_id2))))
      inner join students as ref_11
      on (ref_1.student_id = ref_11.student_id )
    right join students as ref_12
    on (ref_3.student_id2 LIKE
-- 1388540384
 ref_2.xxxxxxxx)
where BENCHMARK
-- 597187635
(
    subq_0.c1,
    JSON_QUOTE
-- 2017060637
(
      case when ref_4.xxxxxxxx ^
-- 1485381380
 ref_4.xxxxxxxx then subq_0.c0 else subq_0.c0 end
        )) is NULL