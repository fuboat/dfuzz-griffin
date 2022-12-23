select  
  ref_3.student_id4 as c0, 
  ref_3.ttt as c1, 
  ref_2.ttt as c2, 
  (select xxxxxxxx from students3)
     as c3, 
  ref_2.ttt as c4, 
  ref_2.ttt as c5, 
  case when (1=1) then ref_1.ttt else ref_1.ttt end
     as c6, 
  ref_3.xxxxxxxx as c7, 
  subq_0.c0 as c8, 
  ref_4.student_id2 as c9, 
  ref_4.student_id2 as c10
from 
  (select  
          ref_0.xxxxxxxx as c0
        from 
          students3 as ref_0
        where (ref_0.xxxxxxxx !=
-- 522665740
 ref_0.xxxxxxxx) 
          and ((ref_0.ttt MOD
-- 142611409
 ref_0.xxxxxxxx) 
            or ((ref_0.xxxxxxxx XOR
-- 1353968635
 ref_0.xxxxxxxx) 
              or (ref_0.ttt |
-- 1098809452
 ref_0.xxxxxxxx)))) as subq_0
    right join students3 as ref_1
      right join students3 as ref_2
            left join students3 as ref_3
            on (ref_3.ttt /
-- 914576914
 (select student_id4 from students3)
                  )
          left join students as ref_4
          on (ref_2.xxxxxxxx <>
-- 2140735740
 ref_2.student_id4)
        left join students3 as ref_5
        on (ref_2.xxxxxxxx /
-- 229713172
 ref_2.ttt)
      on (ref_1.xxxxxxxx = ref_5.xxxxxxxx )
    on (ref_4.student_id3 >
-- 82423444
 ref_1.xxxxxxxx)
where case when VALUES
-- 1746943939
(
        ref_3.student_id4) LIKE
-- 91464932
 ref_2.ttt then ref_3.ttt else ref_3.ttt end
     >
-- 1724694082
 coalesce(ref_5.ttt,
    ref_3.ttt)