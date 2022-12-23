select  
  JSON_STORAGE_SIZE
-- 2061606711
(
    subq_0.c1) as c0, 
  subq_2.c2 as c1
from 
  (select  
            51 as c0, 
            ref_0.student_id2 as c1, 
            ref_0.student_id3 as c2, 
            ref_0.student_id as c3, 
            ref_0.student_id2 as c4, 
            ref_0.student_id as c5, 
            ref_0.student_id2 as c6, 
            ref_0.student_id2 as c7, 
            ref_0.student_id as c8, 
            ref_0.student_id as c9, 
            30 as c10, 
            ref_0.student_id as c11, 
            ref_0.student_id3 as c12, 
            ref_0.student_id as c13, 
            ref_0.student_id2 as c14, 
            ref_0.student_id3 as c15, 
            (select xxxxxxxx from students3)
               as c16
          from 
            students as ref_0
          where (1<>1)) as subq_0
      right join (select  
            (select student_id3 from students)
               as c0, 
            ref_3.student_id4 as c1, 
            ref_5.student_id4 as c2, 
            ref_5.xxxxxxxx as c3, 
            ref_1.xxxxxxxx as c4, 
            ref_6.student_id4 as c5, 
            ref_2.student_id4 as c6
          from 
            students3 as ref_1
                  left join students3 as ref_2
                  on (((((ref_2.xxxxxxxx AND
-- 407545848
 ref_1.xxxxxxxx) 
                            or ((1<>1))) 
                          or (null !=
-- 66056987
 ref_2.ttt)) 
                        or (ref_2.student_id4 =
-- 471794716
 ref_2.student_id4)) 
                      or ((select xxxxxxxx from students3)
                           =
-- 1397128771
 ref_1.xxxxxxxx))
                inner join students3 as ref_3
                on (ref_2.ttt is not NULL)
              left join students as ref_4
                right join students3 as ref_5
                  inner join students3 as ref_6
                  on (ref_6.student_id4 is NULL)
                on ((1<>1))
              on ((1=1))
          where ref_4.student_id &
-- 643382209
 ref_6.xxxxxxxx) as subq_1
      on (null ^
-- 610090555
 (select ttt from students3)
            )
    inner join (select  
          ref_7.student_id3 as c0, 
          case when null >=
-- 1479250269
 null then ref_7.student_id2 else ref_7.student_id2 end
             as c1, 
          ref_7.student_id3 as c2
        from 
          students as ref_7
        where ((select ttt from students3)
               >
-- 897347940
 (select xxxxxxxx from students3)
              ) 
          and (((ref_7.student_id3 <
-- 1598466328
 (select xxxxxxxx from students3)
                  ) 
              and ((1=1))) 
            and (ref_7.student_id2 LIKE
-- 87460459
 ref_7.student_id))) as subq_2
    on (subq_0.c13 is NULL)
where (VALUES
-- 1764410257
(
      subq_0.c16) /
-- 439515583
 subq_1.c3) 
  or (((subq_1.c2 is not NULL) 
      and (subq_1.c3 MOD
-- 150864827
 case when subq_0.c14 is not NULL then (select ttt from students3)
             else (select ttt from students3)
             end
          )) 
    or (subq_0.c0 /
-- 1087130583
 subq_0.c3))