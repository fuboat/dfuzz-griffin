select  
  subq_0.c9 as c0, 
  subq_0.c8 as c1
from 
  (select  
        84 as c0, 
        ref_2.ttt as c1, 
        ref_6.ttt as c2, 
        11 as c3, 
        ref_2.ttt as c4, 
        ref_1.student_id as c5, 
        ref_6.student_id4 as c6, 
        coalesce(ref_4.xxxxxxxx,
          ref_8.xxxxxxxx) as c7, 
        ref_8.ttt as c8, 
        ref_8.ttt as c9, 
        case when (ref_4.xxxxxxxx *
-- 1869470124
 ref_4.xxxxxxxx) 
            and (ref_3.student_id >=
-- 950390868
 ref_6.student_id4) then ref_4.student_id4 else ref_4.student_id4 end
           as c10, 
        ref_3.student_id2 as c11, 
        ref_0.student_id2 as c12, 
        ref_0.student_id2 as c13, 
        ref_4.ttt as c14, 
        ref_3.student_id as c15, 
        ref_5.student_id as c16, 
        ref_1.student_id as c17, 
        ref_5.student_id3 as c18, 
        ref_7.student_id as c19, 
        ref_6.student_id4 as c20, 
        ref_0.student_id as c21, 
        ref_7.student_id as c22
      from 
        students as ref_0
                inner join students as ref_1
                on (ref_1.student_id2 is NULL)
              right join students3 as ref_2
              on ((1<>1))
            right join students as ref_3
            on (ref_2.ttt is NULL)
          left join students3 as ref_4
              inner join students as ref_5
              on (((1=1)) 
                  or (ref_4.xxxxxxxx %
-- 572660336
 ref_5.student_id))
            right join students3 as ref_6
                right join students as ref_7
                on ((ref_6.xxxxxxxx /
-- 1987231011
 ref_6.ttt) 
                    and (ref_6.xxxxxxxx <=
-- 238962600
 ref_7.student_id))
              inner join students3 as ref_8
              on (ref_6.student_id4 = ref_8.student_id4 )
            on (ref_8.ttt /
-- 1186452551
 ref_4.xxxxxxxx)
          on (ref_1.student_id = ref_5.student_id )
      where ((1<>1)) 
        or (ref_6.xxxxxxxx LIKE
-- 136495343
 (select ttt from students3)
            )) as subq_0
where (subq_0.c12 is NULL) 
  or (subq_0.c7 <
-- 933110197
 VALUES
-- 588965557
(
      subq_0.c7))