select  
  ref_9.xxxxxxxx as c0, 
  ref_9.student_id4 as c1, 
  subq_1.c1 as c2, 
  subq_2.c1 as c3, 
  subq_2.c1 as c4, 
  ref_9.ttt as c5, 
  subq_2.c1 as c6, 
  case when ((EXISTS (
          select  
              ref_11.ttt as c0, 
              ref_11.ttt as c1, 
              ref_10.ttt as c2, 
              subq_1.c3 as c3, 
              ref_10.student_id4 as c4, 
              ref_9.xxxxxxxx as c5, 
              ref_9.ttt as c6
            from 
              students3 as ref_10
                right join students3 as ref_11
                on ((1<>1))
            where ref_10.ttt LIKE
-- 1752367198
 ref_9.xxxxxxxx)) 
        and (ref_9.ttt >
-- 1503075218
 case when ref_9.xxxxxxxx is NULL then ref_9.xxxxxxxx else ref_9.xxxxxxxx end
            )) 
      or (ref_9.xxxxxxxx is NULL) then ref_3.student_id else ref_3.student_id end
     as c7, 
  ref_3.student_id3 as c8, 
  subq_0.c0 as c9
from 
  (select  
            ref_0.ttt as c0, 
            ref_0.student_id4 as c1, 
            ref_0.ttt as c2
          from 
            students3 as ref_0
          where ref_0.ttt LIKE
-- 1752367198
 ref_0.xxxxxxxx) as subq_0
      left join (select  
              ref_1.student_id2 as c0, 
              ref_1.student_id as c1, 
              ref_1.student_id2 as c2, 
              ref_1.student_id3 as c3
            from 
              students as ref_1
            where ((EXISTS (
                  select  
                      ref_1.student_id as c0, 
                      (select student_id4 from students3)
                         as c1, 
                      ref_1.student_id2 as c2, 
                      ref_1.student_id2 as c3, 
                      ref_1.student_id2 as c4, 
                      ref_2.ttt as c5, 
                      ref_1.student_id3 as c6, 
                      ref_1.student_id2 as c7, 
                      ref_1.student_id2 as c8, 
                      ref_1.student_id2 as c9, 
                      ref_1.student_id as c10, 
                      ref_1.student_id2 as c11, 
                      ref_2.ttt as c12, 
                      ref_2.xxxxxxxx as c13, 
                      61 as c14, 
                      ref_1.student_id3 as c15, 
                      ref_1.student_id3 as c16, 
                      ref_1.student_id3 as c17, 
                      ref_1.student_id3 as c18, 
                      ref_1.student_id2 as c19, 
                      ref_2.ttt as c20, 
                      ref_1.student_id as c21
                    from 
                      students3 as ref_2
                    where (ref_2.ttt AND
-- 1638341203
 ref_2.xxxxxxxx) 
                      and (ref_2.ttt AND
-- 1638341203
 ref_2.xxxxxxxx))) 
                or ((1<>1))) 
              and (null %
-- 650376838
 null)) as subq_1
        right join students as ref_3
        on (subq_1.c3 is NULL)
      on (26 &&
-- 1046091840
 case when subq_0.c2 ||
-- 557878660
 (select xxxxxxxx from students3)
                 then null else null end
            )
    left join (select  
            ref_6.student_id2 as c0, 
            ref_7.student_id2 as c1
          from 
            students3 as ref_4
                inner join students as ref_5
                on ((ref_5.student_id3 *
-- 468358023
 ref_4.student_id4) 
                    and (ref_4.ttt MOD
-- 169687919
 ref_4.ttt))
              inner join students as ref_6
                inner join students as ref_7
                on (EXISTS (
                    select  
                        ref_8.student_id as c0, 
                        ref_6.student_id2 as c1, 
                        ref_6.student_id2 as c2, 
                        ref_7.student_id as c3, 
                        ref_6.student_id2 as c4, 
                        (select student_id from students)
                           as c5, 
                        (select student_id3 from students)
                           as c6, 
                        (select xxxxxxxx from students3)
                           as c7, 
                        ref_8.student_id as c8, 
                        ref_8.student_id3 as c9, 
                        ref_8.student_id as c10, 
                        ref_6.student_id as c11, 
                        ref_6.student_id as c12, 
                        ref_7.student_id as c13, 
                        ref_6.student_id2 as c14
                      from 
                        students as ref_8
                      where null <>
-- 1411681975
 (select student_id4 from students3)
                          ))
              on (ref_5.student_id = ref_7.student_id )
          where (ref_4.ttt %
-- 650376838
 ref_4.ttt) 
            and (ref_4.xxxxxxxx !=
-- 977987422
 ref_4.xxxxxxxx)) as subq_2
      left join students3 as ref_9
      on (subq_2.c1 = ref_9.student_id4 )
    on (ref_9.ttt !=
-- 2071065054
 subq_0.c0)
where ref_9.student_id4 >=
-- 1887097654
 case when ((subq_0.c0 &&
-- 1385006734
 ref_9.ttt) 
        and (subq_1.c2 is NULL)) 
      or (subq_2.c0 is NULL) then VALUES
-- 1549678649
(
      subq_0.c2) else VALUES
-- 1549678649
(
      subq_0.c2) end
    