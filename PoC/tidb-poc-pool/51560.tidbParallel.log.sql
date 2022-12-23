select  
  case when nullif(ref_3.xxxxxxxx,
        ref_3.xxxxxxxx) &
-- 1975960378
 case when (1<>1) then case when ref_3.xxxxxxxx <=
-- 1273911899
 ref_3.ttt then ref_3.xxxxxxxx else ref_3.xxxxxxxx end
           else case when ref_3.xxxxxxxx <=
-- 1273911899
 ref_3.ttt then ref_3.xxxxxxxx else ref_3.xxxxxxxx end
           end
         then subq_0.c0 else subq_0.c0 end
     as c0, 
  ref_3.student_id4 as c1, 
  subq_0.c0 as c2, 
  ref_3.student_id4 as c3, 
  (select student_id2 from students)
     as c4, 
  case when (EXISTS (
        select  
            ref_3.student_id4 as c0, 
            ref_4.xxxxxxxx as c1, 
            subq_0.c0 as c2, 
            ref_5.xxxxxxxx as c3, 
            ref_3.ttt as c4, 
            ref_3.ttt as c5, 
            ref_4.xxxxxxxx as c6, 
            subq_0.c0 as c7, 
            ref_4.xxxxxxxx as c8, 
            (select ttt from students3)
               as c9
          from 
            students3 as ref_4
              inner join students3 as ref_5
              on ((1=1))
          where ref_3.student_id4 is not NULL)) 
      and (case when ref_3.student_id4 is not NULL then ref_3.student_id4 else ref_3.student_id4 end
           LIKE
-- 1503885238
 coalesce(null,
          ref_3.xxxxxxxx)) then ref_3.ttt else ref_3.ttt end
     as c5, 
  19 as c6
from 
  (select  
          ref_0.student_id4 as c0
        from 
          students3 as ref_0
              left join students as ref_1
              on (((1<>1)) 
                  and (ref_1.student_id3 |
-- 1543324176
 ref_0.ttt))
            inner join students3 as ref_2
            on (ref_1.student_id <=
-- 1470503465
 ref_2.ttt)
        where ((null |
-- 1931513970
 ref_1.student_id2) 
            and ((1<>1))) 
          and (ref_1.student_id3 <
-- 933110197
 ref_2.xxxxxxxx)) as subq_0
    right join students3 as ref_3
    on (subq_0.c0 = ref_3.student_id4 )
where nullif(subq_0.c0,
    VALUES
-- 425380177
(
      ref_3.ttt)) XOR
-- 2045826607
 ref_3.ttt