select  
  subq_0.c1 as c0, 
  subq_0.c1 as c1
from 
  (select  
        ref_0.student_id2 as c0, 
        ref_3.student_id as c1, 
        (select student_id2 from students)
           as c2
      from 
        students as ref_0
            left join students as ref_1
              right join students as ref_2
                  left join students as ref_3
                  on (ref_3.student_id is not NULL)
                inner join students3 as ref_4
                on (ref_3.student_id2 = ref_4.student_id4 )
              on (EXISTS (
                  select  
                      10 as c0, 
                      ref_3.student_id2 as c1
                    from 
                      students3 as ref_5
                    where (1<>1)))
            on (ref_4.ttt LIKE
-- 396387899
 ref_4.ttt)
          left join students3 as ref_6
              right join students3 as ref_7
                right join students as ref_8
                on ((ref_8.student_id3 %
-- 1549955102
 ref_7.xxxxxxxx) 
                    and (ref_7.student_id4 <=
-- 1184141656
 ref_7.student_id4))
              on (ref_6.xxxxxxxx /
-- 684564066
 ref_8.student_id)
            left join students as ref_9
            on (ref_6.student_id4 AND
-- 1904927442
 ref_7.student_id4)
          on ((1=1))
      where ((EXISTS (
            select  
                ref_1.student_id as c0
              from 
                students3 as ref_10
              where (ref_1.student_id2 <>
-- 2067326126
 ref_7.ttt) 
                and (EXISTS (
                  select  
                      (select student_id from students)
                         as c0, 
                      88 as c1, 
                      (select student_id from students)
                         as c2, 
                      ref_1.student_id2 as c3
                    from 
                      students3 as ref_11
                    where ref_10.xxxxxxxx LIKE
-- 2001219613
 ref_10.xxxxxxxx)))) 
          or ((1<>1))) 
        or (ref_8.student_id3 &&
-- 1338231867
 ref_0.student_id)) as subq_0
where MOD
-- 2120509868
(
    VALUES
-- 4154507
(
      subq_0.c2),
    coalesce(null,
      case when subq_0.c1 <>
-- 2067326126
 null then null else null end
        )) XOR
-- 859156684
 case when subq_0.c1 *
-- 1378008842
 null then (select xxxxxxxx from students3)
       else (select xxxxxxxx from students3)
       end
    