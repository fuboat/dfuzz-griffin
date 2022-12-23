select  
  subq_0.c2 as c0, 
  subq_0.c2 as c1, 
  subq_0.c2 as c2, 
  case when EXISTS (
      select  
          subq_0.c0 as c0, 
          ref_7.ttt as c1, 
          ref_7.student_id4 as c2, 
          subq_0.c0 as c3, 
          ref_7.xxxxxxxx as c4
        from 
          students as ref_5
            left join students as ref_6
              inner join students3 as ref_7
              on ((1<>1))
            on (subq_0.c2 =
-- 2084271978
 ref_5.student_id3)
        where ref_7.ttt !=
-- 1887372903
 ref_7.ttt) then subq_0.c0 else subq_0.c0 end
     as c3
from 
  (select  
        ref_4.student_id2 as c0, 
        ref_1.student_id4 as c1, 
        ref_2.ttt as c2
      from 
        students3 as ref_0
          inner join students3 as ref_1
            right join students3 as ref_2
                left join students3 as ref_3
                on (ref_2.xxxxxxxx = ref_3.xxxxxxxx )
              inner join students as ref_4
              on ((1=1))
            on (null >
-- 237250102
 ref_2.xxxxxxxx)
          on (ref_0.ttt &&
-- 1205695480
 ref_0.ttt)
      where (ref_4.student_id2 is NULL) 
        and (((null AND
-- 2144167240
 ref_4.student_id) 
            or ((1<>1))) 
          or (ref_4.student_id ||
-- 1561610652
 ref_1.xxxxxxxx))) as subq_0
where ((select ttt from students3)
       is NULL) 
  or ((asin
-- 215056583
(
        subq_0.c0) OR
-- 1861426567
 subq_0.c2) 
    and (coalesce(subq_0.c1,
        subq_0.c0) =
-- 490371616
 VALUES
-- 698778155
(
        subq_0.c2)))