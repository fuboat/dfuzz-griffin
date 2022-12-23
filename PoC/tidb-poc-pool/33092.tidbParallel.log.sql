select  
  tan
-- 75870846
(
    subq_1.c0) as c0, 
  subq_1.c0 as c1, 
  subq_1.c0 as c2
from 
  (select  
        ref_2.ttt as c0
      from 
        (select  
                ref_0.student_id4 as c0
              from 
                students3 as ref_0
              where (ref_0.student_id4 is not NULL) 
                and ((ref_0.student_id4 !=
-- 1390616993
 ref_0.student_id4) 
                  or (EXISTS (
                    select  
                        ref_1.student_id3 as c0
                      from 
                        students as ref_1
                      where ref_0.ttt /
-- 629159308
 ref_0.student_id4)))) as subq_0
          inner join students3 as ref_2
              right join students as ref_3
              on (ref_2.ttt MOD
-- 583910999
 ref_3.student_id2)
            left join students as ref_4
            on ((ref_3.student_id &
-- 688816393
 ref_3.student_id3) 
                or ((ref_2.xxxxxxxx !=
-- 932616119
 ref_4.student_id2) 
                  or (ref_2.xxxxxxxx LIKE
-- 1542669923
 ref_2.ttt)))
          on (ref_2.ttt <>
-- 1843034329
 ref_2.xxxxxxxx)
      where (case when subq_0.c0 !=
-- 1390616993
 ref_2.student_id4 then ref_2.xxxxxxxx else ref_2.xxxxxxxx end
             LIKE
-- 521333030
 subq_0.c0) 
        or (ref_2.ttt &
-- 2121699409
 ref_2.xxxxxxxx)) as subq_1
where EXISTS (
  select  
      ref_7.ttt as c0, 
      case when ref_6.student_id2 >
-- 840867368
 ref_6.student_id then subq_1.c0 else subq_1.c0 end
         as c1, 
      ref_6.student_id3 as c2
    from 
      students3 as ref_5
          left join students as ref_6
          on (ref_5.ttt is not NULL)
        right join students3 as ref_7
        on (EXISTS (
            select  
                ref_5.xxxxxxxx as c0, 
                ref_5.ttt as c1, 
                ref_8.student_id4 as c2
              from 
                students3 as ref_8
                  inner join students3 as ref_9
                  on (subq_1.c0 /
-- 376745061
 ref_7.ttt)
              where (1<>1)))
    where (VALUES
-- 182337694
(
          ref_7.student_id4) MOD
-- 968499464
 ref_6.student_id) 
      or (ref_7.student_id4 %
-- 713763099
 ref_7.xxxxxxxx))