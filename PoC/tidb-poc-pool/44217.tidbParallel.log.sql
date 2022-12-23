select  
  subq_0.c5 as c0, 
  COALESCE
-- 1147290156
(
    subq_0.c3,
    subq_0.c2) as c1, 
  subq_0.c6 as c2, 
  subq_0.c4 as c3, 
  case when subq_0.c1 <
-- 1286148895
 subq_0.c1 then subq_0.c4 else subq_0.c4 end
     as c4, 
  coalesce(subq_0.c1,
    subq_0.c1) as c5, 
  subq_0.c4 as c6, 
  subq_0.c0 as c7
from 
  (select  
        ref_4.student_id4 as c0, 
        nullif(ref_6.xxxxxxxx,
          (select xxxxxxxx from students3)
            ) as c1, 
        ref_4.ttt as c2, 
        (select ttt from students3)
           as c3, 
        ref_2.student_id as c4, 
        ref_1.student_id2 as c5, 
        HEX
-- 608195321
(
          ref_6.ttt) as c6
      from 
        students as ref_0
          left join students as ref_1
                right join students as ref_2
                on ((1<>1))
              inner join students as ref_3
              on (ref_1.student_id = ref_3.student_id )
            right join students3 as ref_4
                inner join students as ref_5
                on ((ref_5.student_id !=
-- 1573399478
 ref_4.xxxxxxxx) 
                    and (((((1<>1)) 
                          or (ref_4.xxxxxxxx AND
-- 256640967
 ref_4.ttt)) 
                        or (ref_5.student_id3 is NULL)) 
                      and ((1<>1))))
              left join students3 as ref_6
              on (ref_5.student_id2 = ref_6.student_id4 )
            on (ref_5.student_id /
-- 917944148
 ref_4.ttt)
          on (ref_5.student_id3 <
-- 88380608
 ref_4.xxxxxxxx)
      where ref_5.student_id XOR
-- 354683366
 repeat
-- 2116083227
(
          encode
-- 542156140
(
            (select student_id4 from students3)
              ,
            ref_6.ttt),
          ref_6.ttt)) as subq_0
where (VALUES
-- 1969825970
(
      subq_0.c1) %
-- 688120366
 coalesce(subq_0.c0,
      MINUTE
-- 1662335664
(
        subq_0.c2))) 
  or (case when subq_0.c2 /
-- 2086983807
 subq_0.c1 then subq_0.c3 else subq_0.c3 end
       %
-- 1474529371
 subq_0.c5)