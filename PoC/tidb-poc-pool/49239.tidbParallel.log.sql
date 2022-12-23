select  
  subq_0.c0 as c0, 
  subq_0.c0 as c1, 
  subq_0.c0 as c2, 
  subq_0.c0 as c3, 
  subq_0.c0 as c4, 
  RAND
-- 367085193
(
    POWER
-- 1593740418
(
      7,
      subq_0.c0)) as c5, 
  subq_0.c0 as c6, 
  subq_0.c0 as c7, 
  subq_0.c0 as c8, 
  subq_0.c0 as c9, 
  subq_0.c0 as c10, 
  75 as c11, 
  (select student_id3 from students)
     as c12, 
  subq_0.c0 as c13, 
  (select ttt from students3)
     as c14, 
  62 as c15, 
  subq_0.c0 as c16, 
  97 as c17, 
  subq_0.c0 as c18
from 
  (select  
        ref_6.xxxxxxxx as c0
      from 
        students3 as ref_0
              inner join students3 as ref_1
              on ((ref_1.ttt XOR
-- 1282648518
 ref_0.student_id4) 
                  or (ref_1.ttt ||
-- 1747844822
 ref_0.xxxxxxxx))
            inner join students3 as ref_2
            on (ref_0.student_id4 &
-- 1780695788
 ref_2.ttt)
          right join students as ref_3
              inner join students as ref_4
              on (EXISTS (
                  select  
                      ref_5.student_id4 as c0, 
                      ref_4.student_id3 as c1
                    from 
                      students3 as ref_5
                    where (1<>1)))
            right join students3 as ref_6
            on (ref_4.student_id3 ||
-- 1502781486
 ref_3.student_id3)
          on ((((ref_2.student_id4 MOD
-- 1748349614
 ref_2.xxxxxxxx) 
                  and (null ||
-- 937558955
 ref_6.ttt)) 
                or (((ref_1.xxxxxxxx &&
-- 269455306
 ref_3.student_id) 
                    or ((1<>1))) 
                  or ((1=1)))) 
              or (ref_2.xxxxxxxx /
-- 1782436840
 ref_1.student_id4))
      where ref_4.student_id2 is NULL) as subq_0
where EXISTS (
  select  
      ref_8.student_id2 as c0, 
      subq_0.c0 as c1, 
      ref_8.student_id2 as c2
    from 
      (select  
              ref_7.student_id4 as c0, 
              ref_7.student_id4 as c1, 
              ref_7.xxxxxxxx as c2, 
              subq_0.c0 as c3, 
              subq_0.c0 as c4, 
              subq_0.c0 as c5
            from 
              students3 as ref_7
            where (ref_7.xxxxxxxx is NULL) 
              or (ref_7.ttt <
-- 680466996
 ref_7.ttt)) as subq_1
        left join students as ref_8
        on (subq_1.c0 = ref_8.student_id )
    where (VALUES
-- 571876647
(
          subq_1.c3) %
-- 1131176229
 ref_8.student_id3) 
      and ((ref_8.student_id2 ||
-- 733327814
 subq_1.c4) 
        and ((null ||
-- 1747844822
 subq_0.c0) 
          and (ref_8.student_id3 ||
-- 76593093
 (select ttt from students3)
              ))))