select  
  subq_0.c1 as c0, 
  subq_0.c2 as c1, 
  subq_0.c2 as c2, 
  subq_0.c0 as c3, 
  subq_0.c4 as c4, 
  subq_0.c3 as c5, 
  24 as c6, 
  (select student_id from students)
     as c7, 
  subq_0.c1 as c8, 
  subq_0.c0 as c9, 
  subq_0.c2 as c10, 
  subq_0.c3 as c11, 
  subq_0.c4 as c12, 
  72 as c13, 
  subq_0.c3 as c14, 
  subq_0.c0 as c15, 
  47 as c16, 
  subq_0.c4 as c17, 
  subq_0.c0 as c18, 
  concat
-- 950038936
(
    subq_0.c2,
    BINARY
-- 900104667
(
      case when subq_0.c2 is not NULL then subq_0.c1 else subq_0.c1 end
        )) as c19, 
  case when EXISTS (
      select  
          ref_11.student_id as c0, 
          (select student_id4 from students3)
             as c1, 
          subq_0.c4 as c2
        from 
          students as ref_11
        where (1<>1)) then subq_0.c1 else subq_0.c1 end
     as c20
from 
  (select  
        ref_0.ttt as c0, 
        ref_8.student_id as c1, 
        ref_8.student_id as c2, 
        ref_1.student_id2 as c3, 
        80 as c4
      from 
        students3 as ref_0
                inner join students as ref_1
                on (ref_0.student_id4 = ref_1.student_id )
              right join students as ref_2
              on ((ref_0.ttt /
-- 1760281936
 ref_0.ttt) 
                  or ((ref_0.student_id4 MOD
-- 2004504234
 ref_0.ttt) 
                    and ((1<>1))))
            left join students as ref_3
            on (ref_1.student_id = ref_3.student_id )
          inner join students3 as ref_4
            left join students3 as ref_5
                  inner join students as ref_6
                  on (ref_5.ttt MOD
-- 1450956042
 ref_5.ttt)
                inner join students3 as ref_7
                  left join students as ref_8
                  on (ref_8.student_id3 is NULL)
                on (ref_6.student_id2 = ref_7.student_id4 )
              right join students as ref_9
              on (ref_7.ttt <>
-- 1472713773
 ref_8.student_id2)
            on (ref_5.ttt *
-- 1631518149
 (select xxxxxxxx from students3)
                  )
          on (ref_5.ttt MOD
-- 2002495425
 ref_4.xxxxxxxx)
      where EXISTS (
        select  
            62 as c0, 
            ref_5.ttt as c1
          from 
            students as ref_10
          where ((ref_5.ttt &&
-- 959997301
 ref_6.student_id3) 
              or ((1<>1))) 
            or (ref_5.ttt !=
-- 596516649
 ref_4.xxxxxxxx))) as subq_0
where VALUES
-- 1028676782
(
    subq_0.c1) <=
-- 552473416
 subq_0.c0