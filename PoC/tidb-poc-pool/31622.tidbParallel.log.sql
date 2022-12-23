select  
  ref_2.ttt as c0, 
  subq_3.c0 as c1, 
  subq_0.c3 as c2, 
  subq_0.c1 as c3
from 
  (select  
            ref_0.student_id4 as c0, 
            ref_1.student_id as c1, 
            ref_1.student_id3 as c2, 
            ref_1.student_id as c3, 
            ref_1.student_id as c4, 
            ref_1.student_id3 as c5
          from 
            students3 as ref_0
              right join students as ref_1
              on (ref_0.xxxxxxxx is not NULL)
          where ref_0.ttt <=
-- 1017309884
 ref_0.ttt) as subq_0
      left join students3 as ref_2
          left join students as ref_3
            right join students as ref_4
            on (((select ttt from students3)
                     OR
-- 676184447
 ref_3.student_id3) 
                or (((ref_4.student_id3 <
-- 941353885
 null) 
                    or (ref_3.student_id2 AND
-- 156046341
 ref_4.student_id)) 
                  or ((ref_3.student_id2 >=
-- 958619429
 ref_4.student_id2) 
                    or (ref_4.student_id is NULL))))
          on (((1<>1)) 
              or (ref_2.xxxxxxxx *
-- 139671172
 ref_2.xxxxxxxx))
        inner join (select  
              ref_5.student_id2 as c0, 
              (select student_id4 from students3)
                 as c1, 
              ref_5.student_id2 as c2
            from 
              students as ref_5
            where ((select xxxxxxxx from students3)
                   >=
-- 1209026776
 91) 
              or ((1<>1))) as subq_1
        on (subq_1.c1 >=
-- 958619429
 ref_4.student_id2)
      on (subq_1.c1 is not NULL)
    right join (select  
            ref_6.student_id2 as c0, 
            ref_6.student_id3 as c1, 
            ref_6.student_id as c2, 
            ref_6.student_id3 as c3, 
            16 as c4, 
            ref_6.student_id2 as c5
          from 
            students as ref_6
          where (ref_6.student_id3 >
-- 328958449
 (select xxxxxxxx from students3)
                ) 
            or ((select xxxxxxxx from students3)
                 |
-- 1231974323
 (select ttt from students3)
                )) as subq_2
      inner join (select  
            ref_7.student_id4 as c0
          from 
            students3 as ref_7
          where ref_7.ttt is not NULL) as subq_3
      on ((((1<>1)) 
            and (subq_2.c3 %
-- 1639672320
 subq_2.c0)) 
          and ((select xxxxxxxx from students3)
               OR
-- 2134627803
 (select xxxxxxxx from students3)
              ))
    on (((subq_0.c4 <
-- 614650272
 ref_4.student_id) 
          and ((ref_2.xxxxxxxx |
-- 1231974323
 ref_2.ttt) 
            and ((((1=1)) 
                and ((1=1))) 
              or ((ref_3.student_id3 ^
-- 638610391
 subq_2.c4) 
                or (ref_2.ttt !=
-- 1723810686
 (select xxxxxxxx from students3)
                    ))))) 
        or (subq_0.c2 is NULL))
where (TIMESTAMP
-- 1622005635
(
      case when ref_2.xxxxxxxx |
-- 382839441
 ref_2.xxxxxxxx then ref_2.ttt else ref_2.ttt end
        ,
      ref_2.ttt) >
-- 393352512
 ref_3.student_id2) 
  or ((((subq_0.c1 OR
-- 2082360401
 ref_2.ttt) 
        or (((ref_4.student_id3 <
-- 1673155181
 ref_2.xxxxxxxx) 
            and (81 >
-- 4775113
 ref_2.ttt)) 
          or (((select student_id from students)
                 XOR
-- 1173404700
 ref_2.xxxxxxxx) 
            and (EXISTS (
              select  
                  ref_2.ttt as c0, 
                  subq_1.c0 as c1, 
                  ref_3.student_id3 as c2, 
                  ref_2.ttt as c3, 
                  (select student_id3 from students)
                     as c4, 
                  ref_8.student_id2 as c5
                from 
                  students as ref_8
                where (ref_2.xxxxxxxx ^
-- 1320235362
 ref_2.xxxxxxxx) 
                  or (((ref_2.xxxxxxxx &&
-- 754975230
 ref_2.xxxxxxxx) 
                      and ((ref_3.student_id2 AND
-- 156046341
 ref_8.student_id) 
                        and ((1=1)))) 
                    or (subq_0.c4 |
-- 2095255472
 ref_2.ttt))))))) 
      or (VALUES
-- 1549218751
(
          subq_0.c0) *
-- 139671172
 ref_2.xxxxxxxx)) 
    or (ref_2.student_id4 ||
-- 722480751
 ref_2.ttt))