select  
  case when ref_2.student_id2 is not NULL then (select student_id2 from students)
       else (select student_id2 from students)
       end
     as c0, 
  ref_2.student_id2 as c1, 
  subq_1.c4 as c2, 
  concat_ws
-- 1255961878
(
    coalesce(ref_5.ttt,
      (select ttt from students3)
        ),
    ref_0.student_id) as c3
from 
  students as ref_0
      inner join students as ref_1
          right join students as ref_2
          on (ref_2.student_id2 is NULL)
        right join (select  
              36 as c0, 
              ref_3.ttt as c1, 
              ref_3.xxxxxxxx as c2
            from 
              students3 as ref_3
            where ref_3.ttt !=
-- 1804289383
 ref_3.ttt) as subq_0
        on (ref_2.student_id3 = subq_0.c0 )
      on (subq_0.c1 >
-- 446340713
 subq_0.c1)
    inner join students as ref_4
      inner join students3 as ref_5
          inner join students as ref_6
              inner join students as ref_7
              on (null XOR
-- 941804289
 null)
            inner join students as ref_8
            on (ref_8.student_id3 &&
-- 221558440
 (select ttt from students3)
                  )
          on (ref_5.student_id4 = ref_8.student_id )
        inner join (select  
              ref_9.student_id2 as c0, 
              ref_9.student_id2 as c1, 
              ref_9.student_id as c2, 
              ref_9.student_id2 as c3, 
              ref_9.student_id as c4, 
              ref_9.student_id3 as c5, 
              (select student_id4 from students3)
                 as c6, 
              23 as c7
            from 
              students as ref_9
            where (1=1)) as subq_1
        on ((select xxxxxxxx from students3)
               %
-- 572660336
 ref_7.student_id2)
      on (ref_5.xxxxxxxx OR
-- 1232056856
 16)
    on (subq_0.c2 |
-- 845563291
 VALUES
-- 1612071710
(
          subq_0.c2))
where ((((ref_4.student_id2 is NULL) 
        and ((EXISTS (
            select  
                ref_8.student_id3 as c0, 
                ref_10.student_id2 as c1, 
                (select student_id3 from students)
                   as c2, 
                (select xxxxxxxx from students3)
                   as c3, 
                subq_0.c2 as c4, 
                ref_4.student_id2 as c5, 
                ref_1.student_id as c6, 
                ref_2.student_id3 as c7, 
                ref_2.student_id3 as c8, 
                ref_5.student_id4 as c9, 
                ref_4.student_id as c10
              from 
                students as ref_10
              where (EXISTS (
                  select  
                      (select student_id from students)
                         as c0, 
                      35 as c1, 
                      ref_0.student_id3 as c2, 
                      ref_11.ttt as c3, 
                      ref_10.student_id2 as c4, 
                      ref_6.student_id2 as c5, 
                      ref_6.student_id3 as c6, 
                      ref_1.student_id as c7, 
                      36 as c8, 
                      ref_11.student_id4 as c9, 
                      ref_2.student_id as c10, 
                      ref_10.student_id as c11, 
                      subq_0.c0 as c12, 
                      ref_0.student_id as c13, 
                      ref_4.student_id2 as c14, 
                      ref_2.student_id as c15, 
                      ref_4.student_id3 as c16, 
                      ref_4.student_id2 as c17, 
                      subq_0.c2 as c18, 
                      21 as c19, 
                      (select student_id from students)
                         as c20, 
                      ref_8.student_id as c21, 
                      4 as c22, 
                      ref_10.student_id as c23
                    from 
                      students3 as ref_11
                    where ref_5.ttt is NULL)) 
                and (ref_0.student_id OR
-- 1788014412
 ref_5.ttt))) 
          and (((select ttt from students3)
                 =
-- 476667372
 ref_5.ttt) 
            or (ref_5.ttt ^
-- 452456682
 ref_6.student_id2)))) 
      or ((1<>1))) 
    and (ref_5.ttt XOR
-- 1376035217
 subq_0.c1)) 
  or (EXISTS (
    select  
        subq_1.c5 as c0, 
        ref_6.student_id2 as c1
      from 
        students3 as ref_12
          left join students3 as ref_13
          on (ref_12.ttt &
-- 610515434
 ref_6.student_id3)
      where ref_7.student_id MOD
-- 2137390358
 ref_13.xxxxxxxx))