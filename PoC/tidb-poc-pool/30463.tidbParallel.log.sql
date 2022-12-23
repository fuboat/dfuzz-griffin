select  
  case when JSON_TYPE
-- 1004642738
(
        subq_2.c10) *
-- 2147469841
 subq_3.c6 then subq_3.c1 else subq_3.c1 end
     as c0, 
  subq_2.c5 as c1, 
  ref_2.student_id as c2, 
  subq_1.c1 as c3, 
  ref_4.student_id3 as c4, 
  ref_8.student_id3 as c5, 
  subq_0.c0 as c6, 
  subq_2.c8 as c7, 
  subq_1.c2 as c8, 
  ref_8.student_id3 as c9
from 
  (select  
              ref_0.student_id4 as c0
            from 
              students3 as ref_0
            where (ref_0.student_id4 !=
-- 783368690
 ref_0.ttt) 
              and (((ref_0.student_id4 is NULL) 
                  or (EXISTS (
                    select  
                        ref_1.student_id as c0, 
                        (select student_id2 from students)
                           as c1, 
                        ref_1.student_id as c2, 
                        ref_1.student_id as c3
                      from 
                        students as ref_1
                      where ref_1.student_id !=
-- 1365180540
 ref_0.student_id4))) 
                and ((1<>1)))) as subq_0
        right join students as ref_2
            left join students3 as ref_3
            on (ref_2.student_id2 is not NULL)
          right join students as ref_4
          on (ref_2.student_id2 <
-- 740759355
 ref_3.xxxxxxxx)
        on ((1<>1))
      left join (select  
              ref_6.student_id4 as c0, 
              ref_5.student_id2 as c1, 
              ref_5.student_id as c2, 
              ref_6.ttt as c3, 
              ref_5.student_id2 as c4, 
              ref_5.student_id3 as c5, 
              ref_6.student_id4 as c6, 
              ref_5.student_id3 as c7, 
              ref_6.student_id4 as c8, 
              ref_6.ttt as c9
            from 
              students as ref_5
                inner join students3 as ref_6
                on (33 &
-- 1780695788
 ref_6.ttt)
            where (EXISTS (
                select  
                    ref_5.student_id2 as c0, 
                    ref_7.xxxxxxxx as c1, 
                    ref_6.xxxxxxxx as c2, 
                    ref_5.student_id2 as c3, 
                    ref_7.student_id4 as c4, 
                    ref_6.xxxxxxxx as c5, 
                    ref_5.student_id2 as c6
                  from 
                    students3 as ref_7
                  where ref_7.student_id4 &
-- 1780695788
 ref_7.ttt)) 
              or (((1=1)) 
                and (ref_5.student_id2 |
-- 378469911
 ref_6.ttt))) as subq_1
        left join students as ref_8
        on (subq_1.c0 is NULL)
      on ((ref_3.xxxxxxxx /
-- 1909002904
 ref_2.student_id3) 
          and (((1=1)) 
            and ((ref_3.xxxxxxxx LIKE
-- 1780172261
 ref_3.xxxxxxxx) 
              or (subq_1.c3 %
-- 608413784
 ref_3.xxxxxxxx))))
    inner join (select  
            ref_9.student_id2 as c0, 
            ref_10.ttt as c1, 
            ref_10.xxxxxxxx as c2, 
            ref_9.student_id as c3, 
            ref_10.xxxxxxxx as c4, 
            ref_9.student_id2 as c5, 
            ref_10.student_id4 as c6, 
            ref_9.student_id as c7, 
            ref_9.student_id2 as c8, 
            ref_9.student_id as c9, 
            ref_10.ttt as c10, 
            (select student_id from students)
               as c11, 
            ref_10.student_id4 as c12, 
            ref_10.student_id4 as c13
          from 
            students as ref_9
              inner join students3 as ref_10
              on (ref_9.student_id ^
-- 1655035325
 ref_10.xxxxxxxx)
          where EXISTS (
            select  
                ref_11.student_id4 as c0, 
                ref_10.xxxxxxxx as c1, 
                ref_11.student_id4 as c2, 
                ref_10.xxxxxxxx as c3, 
                ref_9.student_id as c4, 
                ref_9.student_id2 as c5
              from 
                students3 as ref_11
              where ref_11.ttt *
-- 200747796
 ref_10.xxxxxxxx)) as subq_2
      left join (select  
            23 as c0, 
            ref_13.xxxxxxxx as c1, 
            52 as c2, 
            ref_12.student_id3 as c3, 
            ref_12.student_id3 as c4, 
            ref_13.xxxxxxxx as c5, 
            ref_13.xxxxxxxx as c6
          from 
            students as ref_12
              right join students3 as ref_13
              on ((1=1))
          where (EXISTS (
              select  
                  ref_14.student_id as c0, 
                  ref_12.student_id2 as c1, 
                  (select student_id4 from students3)
                     as c2, 
                  ref_12.student_id as c3, 
                  ref_13.ttt as c4
                from 
                  students as ref_14
                where ref_13.xxxxxxxx LIKE
-- 1433102829
 ref_13.ttt)) 
            and (ref_12.student_id2 >
-- 630668850
 ref_12.student_id3)) as subq_3
      on (subq_3.c1 <=
-- 404158660
 subq_2.c2)
    on (subq_2.c1 /
-- 771151432
 ref_3.ttt)
where (VALUES
-- 1778818446
(
      subq_3.c2) MOD
-- 1586903190
 (select student_id from students)
      ) 
  or (subq_1.c3 &
-- 939819582
 subq_1.c3)