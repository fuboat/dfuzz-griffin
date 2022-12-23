select  
  coalesce(ref_0.student_id2,
    ref_0.student_id) as c0, 
  ref_0.student_id2 as c1, 
  subq_0.c0 as c2, 
  UUID_TO_BIN
-- 1144567055
(
    subq_0.c1,
    subq_0.c1) as c3, 
  subq_0.c0 as c4, 
  coalesce(ref_0.student_id2,
    ref_0.student_id2) as c5, 
  ref_0.student_id as c6, 
  (select xxxxxxxx from students3)
     as c7, 
  ref_0.student_id3 as c8, 
  ref_0.student_id as c9
from 
  students as ref_0
    right join (select  
          ref_5.student_id3 as c0, 
          ref_1.ttt as c1
        from 
          students3 as ref_1
                inner join students as ref_2
                on (ref_1.ttt AND
-- 1990377500
 ref_1.ttt)
              inner join students as ref_3
                inner join students3 as ref_4
                  left join students as ref_5
                  on ((1=1))
                on (ref_3.student_id = ref_4.student_id4 )
              on (ref_2.student_id2 = ref_3.student_id )
            right join students3 as ref_6
                right join students3 as ref_7
                on (ref_7.student_id4 !=
-- 564388143
 ref_7.xxxxxxxx)
              left join students3 as ref_8
              on (ref_7.ttt OR
-- 1714066612
 ref_6.student_id4)
            on ((1<>1))
        where ref_1.xxxxxxxx >=
-- 762304962
 ref_8.ttt) as subq_0
    on (ref_0.student_id2 = subq_0.c0 )
where ((nullif(VALUES
-- 54653977
(
          subq_0.c1),
        case when subq_0.c1 <
-- 2120757938
 ref_0.student_id2 then case when subq_0.c1 is not NULL then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
             else case when subq_0.c1 is not NULL then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
             end
          ) >=
-- 762304962
 subq_0.c1) 
    and (EXISTS (
      select  
          ref_0.student_id as c0, 
          ref_12.xxxxxxxx as c1, 
          ref_12.xxxxxxxx as c2, 
          ref_12.student_id4 as c3, 
          subq_0.c0 as c4, 
          (select xxxxxxxx from students3)
             as c5
        from 
          students as ref_9
            left join students3 as ref_10
              right join students3 as ref_11
                inner join students3 as ref_12
                on (ref_0.student_id3 XOR
-- 1053479870
 ref_11.ttt)
              on (null LIKE
-- 577647724
 ref_12.xxxxxxxx)
            on ((ref_11.xxxxxxxx &&
-- 2138356941
 ref_11.xxxxxxxx) 
                or (ref_10.ttt !=
-- 61384897
 ref_11.student_id4))
        where subq_0.c0 is NULL))) 
  and (ref_0.student_id3 <=
-- 700859594
 ref_0.student_id2)