select  
  subq_2.c3 as c0, 
  ref_0.student_id4 as c1
from 
  students3 as ref_0
          inner join students3 as ref_1
          on ((1<>1))
        right join (select  
              ref_2.student_id3 as c0
            from 
              students as ref_2
            where ref_2.student_id <
-- 55947264
 ref_2.student_id3) as subq_0
        on (ref_0.xxxxxxxx ||
-- 799878639
 ref_0.student_id4)
      left join (select  
            ref_3.student_id4 as c0
          from 
            students3 as ref_3
          where ((ref_3.xxxxxxxx OR
-- 1821442763
 ref_3.ttt) 
              and ((select student_id2 from students)
                   is not NULL)) 
            or (ref_3.ttt &
-- 105427188
 ref_3.ttt)) as subq_1
      on (case when ref_1.ttt <>
-- 2133043861
 ref_1.ttt then ref_0.ttt else ref_0.ttt end
             =
-- 55940924
 ref_0.ttt)
    right join (select  
          ref_5.xxxxxxxx as c0, 
          ref_4.student_id2 as c1, 
          ref_5.xxxxxxxx as c2, 
          ref_4.student_id as c3, 
          ref_5.student_id4 as c4
        from 
          students as ref_4
            left join students3 as ref_5
            on ((ref_5.ttt <>
-- 2133043861
 ref_5.ttt) 
                and ((ref_5.xxxxxxxx OR
-- 87440883
 ref_5.student_id4) 
                  and ((ref_5.xxxxxxxx MOD
-- 1473415491
 ref_5.ttt) 
                    or ((ref_5.xxxxxxxx is NULL) 
                      and (null >
-- 162336853
 ref_5.ttt)))))
        where ref_4.student_id2 /
-- 409843790
 ref_5.ttt) as subq_2
    on (ref_1.ttt &
-- 105427188
 ref_1.ttt)
where subq_1.c0 !=
-- 1130200212
 coalesce(case when ref_0.xxxxxxxx &&
-- 635103546
 ref_0.ttt then subq_2.c2 else subq_2.c2 end
      ,
    VALUES
-- 2095716776
(
      ref_1.ttt))