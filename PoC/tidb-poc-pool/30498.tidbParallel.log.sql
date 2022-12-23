select  
  subq_2.c5 as c0, 
  case when json_object
-- 1181089026
(
        subq_1.c6,
        case when subq_2.c2 AND
-- 192669635
 subq_2.c2 then case when subq_2.c4 <=
-- 790102966
 subq_1.c3 then subq_1.c6 else subq_1.c6 end
             else case when subq_2.c4 <=
-- 790102966
 subq_1.c3 then subq_1.c6 else subq_1.c6 end
             end
          ) is not NULL then subq_2.c3 else subq_2.c3 end
     as c1, 
  subq_2.c4 as c2, 
  subq_1.c3 as c3, 
  subq_1.c1 as c4
from 
  (select  
          subq_0.c15 as c0, 
          subq_0.c0 as c1, 
          subq_0.c10 as c2, 
          subq_0.c2 as c3, 
          subq_0.c13 as c4, 
          case when subq_0.c6 >=
-- 693640292
 (select ttt from students3)
                 then subq_0.c3 else subq_0.c3 end
             as c5, 
          subq_0.c6 as c6, 
          subq_0.c14 as c7, 
          subq_0.c12 as c8, 
          subq_0.c7 as c9, 
          subq_0.c10 as c10, 
          subq_0.c14 as c11
        from 
          (select  
                ref_0.student_id as c0, 
                (select student_id2 from students)
                   as c1, 
                ref_0.student_id3 as c2, 
                ref_0.student_id as c3, 
                ref_0.student_id3 as c4, 
                ref_0.student_id as c5, 
                ref_0.student_id as c6, 
                ref_0.student_id as c7, 
                ref_0.student_id3 as c8, 
                6 as c9, 
                ref_0.student_id3 as c10, 
                ref_0.student_id3 as c11, 
                ref_0.student_id2 as c12, 
                ref_0.student_id as c13, 
                ref_0.student_id3 as c14, 
                ref_0.student_id2 as c15
              from 
                students as ref_0
              where (select xxxxxxxx from students3)
                   &&
-- 971042974
 (select ttt from students3)
                  ) as subq_0
        where (null MOD
-- 1341470686
 (select xxxxxxxx from students3)
              ) 
          or (subq_0.c14 is NULL)) as subq_1
    right join (select  
          ref_1.student_id4 as c0, 
          ref_1.ttt as c1, 
          ref_1.xxxxxxxx as c2, 
          ref_1.student_id4 as c3, 
          ref_1.ttt as c4, 
          ref_1.student_id4 as c5, 
          ref_1.ttt as c6
        from 
          students3 as ref_1
        where ref_1.ttt is NULL) as subq_2
    on (subq_1.c5 is NULL)
where subq_2.c4 LIKE
-- 150864827
 coalesce(subq_1.c8,
    VALUES
-- 463892352
(
      subq_2.c2))