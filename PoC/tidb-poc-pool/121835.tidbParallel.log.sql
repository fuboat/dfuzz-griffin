select  
  subq_0.c0 as c0, 
  subq_0.c0 as c1, 
  subq_0.c1 as c2, 
  subq_0.c0 as c3, 
  subq_0.c0 as c4
from 
  (select  
        ref_4.xxxxxxxx as c0, 
        ref_4.ttt as c1, 
        ref_0.xxxxxxxx as c2, 
        ref_4.xxxxxxxx as c3
      from 
        students3 as ref_0
              inner join students as ref_1
              on (ref_1.student_id ||
-- 1388803074
 ref_1.student_id3)
            right join students as ref_2
                inner join students as ref_3
                on (ref_2.student_id = ref_3.student_id )
              right join students3 as ref_4
              on ((1=1))
            on (ref_0.xxxxxxxx = ref_4.xxxxxxxx )
          right join students3 as ref_5
          on (((ref_0.ttt |
-- 628974580
 ref_4.ttt) 
                or (ref_4.ttt *
-- 1573363368
 ref_4.student_id4)) 
              and (ref_4.xxxxxxxx <>
-- 1562402336
 ref_5.xxxxxxxx))
      where ((1=1)) 
        and ((ref_3.student_id is not NULL) 
          or (ref_0.xxxxxxxx !=
-- 1315634022
 ref_0.xxxxxxxx))) as subq_0
where ((LOG2
-- 231366256
(
        JSON_UNQUOTE
-- 1954784284
(
          (select xxxxxxxx from students3)
            )) <>
-- 1069755936
 (select xxxxxxxx from students3)
        ) 
    or ((select ttt from students3)
         OR
-- 1857756970
 subq_0.c1)) 
  or (case when subq_0.c1 /
-- 1244316437
 case when (1=1) then JSON_LENGTH
-- 1171142496
(
            subq_0.c1,
            subq_0.c1) else JSON_LENGTH
-- 1171142496
(
            subq_0.c1,
            subq_0.c1) end
           then JSON_QUOTE
-- 656184096
(
        case when subq_0.c3 is not NULL then subq_0.c2 else subq_0.c2 end
          ) else JSON_QUOTE
-- 656184096
(
        case when subq_0.c3 is not NULL then subq_0.c2 else subq_0.c2 end
          ) end
       *
-- 168002245
 subq_0.c1)