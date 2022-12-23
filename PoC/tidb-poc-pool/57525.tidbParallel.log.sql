select  
  ref_3.student_id3 as c0, 
  coalesce(subq_0.c0,
    subq_1.c8) as c1, 
  subq_1.c16 as c2, 
  subq_1.c24 as c3, 
  ref_3.student_id as c4, 
  case when subq_1.c2 ||
-- 1909850543
 subq_1.c24 then subq_1.c0 else subq_1.c0 end
     as c5, 
  subq_1.c17 as c6, 
  subq_0.c0 as c7, 
  ref_3.student_id3 as c8, 
  ref_3.student_id as c9
from 
  (select  
            ref_0.xxxxxxxx as c0, 
            (select ttt from students3)
               as c1, 
            ref_0.student_id4 as c2
          from 
            students3 as ref_0
              inner join students as ref_1
              on ((ref_0.student_id4 &
-- 1411549676
 null) 
                  or ((ref_1.student_id3 *
-- 150122846
 ref_0.ttt) 
                    and ((1=1))))
          where EXISTS (
            select  
                ref_1.student_id3 as c0, 
                ref_0.student_id4 as c1, 
                (select xxxxxxxx from students3)
                   as c2, 
                ref_0.ttt as c3, 
                ref_1.student_id as c4, 
                ref_0.ttt as c5, 
                ref_1.student_id2 as c6
              from 
                students as ref_2
              where ref_2.student_id is not NULL)) as subq_0
      left join students as ref_3
      on (subq_0.c1 =
-- 1070575321
 subq_0.c1)
    inner join (select  
          ref_4.student_id4 as c0, 
          ref_4.xxxxxxxx as c1, 
          ref_4.ttt as c2, 
          (select student_id4 from students3)
             as c3, 
          ref_4.student_id4 as c4, 
          ref_4.ttt as c5, 
          ref_4.ttt as c6, 
          ref_4.ttt as c7, 
          ref_4.xxxxxxxx as c8, 
          ref_4.student_id4 as c9, 
          ref_4.student_id4 as c10, 
          ref_4.xxxxxxxx as c11, 
          (select xxxxxxxx from students3)
             as c12, 
          ref_4.xxxxxxxx as c13, 
          case when (1<>1) then ref_4.ttt else ref_4.ttt end
             as c14, 
          ref_4.ttt as c15, 
          ref_4.xxxxxxxx as c16, 
          ref_4.xxxxxxxx as c17, 
          ref_4.student_id4 as c18, 
          ref_4.ttt as c19, 
          ref_4.xxxxxxxx as c20, 
          ref_4.ttt as c21, 
          ref_4.ttt as c22, 
          ref_4.ttt as c23, 
          ref_4.xxxxxxxx as c24, 
          ref_4.ttt as c25, 
          ref_4.ttt as c26
        from 
          students3 as ref_4
        where ((select ttt from students3)
               OR
-- 1243439214
 ref_4.student_id4) 
          and (ref_4.xxxxxxxx =
-- 1414647625
 ref_4.student_id4)) as subq_1
    on (((ref_3.student_id is not NULL) 
          or (subq_1.c26 is not NULL)) 
        and (subq_1.c9 /
-- 1789366143
 subq_1.c4))
where subq_1.c22 <
-- 706043324
 VALUES
-- 332682669
(
    subq_1.c12)