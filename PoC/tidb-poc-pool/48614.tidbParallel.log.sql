select  
  subq_0.c2 as c0, 
  coalesce(subq_0.c4,
    (select student_id4 from students3)
      ) as c1, 
  subq_0.c2 as c2, 
  case when subq_0.c1 |
-- 1344593499
 null then subq_0.c0 else subq_0.c0 end
     as c3, 
  70 as c4
from 
  (select  
        ref_3.student_id3 as c0, 
        ref_5.student_id3 as c1, 
        ref_1.xxxxxxxx as c2, 
        ref_5.student_id2 as c3, 
        ref_7.student_id4 as c4
      from 
        students as ref_0
          left join students3 as ref_1
                  inner join students3 as ref_2
                  on (ref_2.xxxxxxxx <
-- 87755422
 ref_2.xxxxxxxx)
                inner join students as ref_3
                on (null *
-- 350322227
 ref_1.xxxxxxxx)
              right join students as ref_4
                left join students as ref_5
                on (EXISTS (
                    select  
                        ref_5.student_id3 as c0, 
                        34 as c1, 
                        ref_4.student_id as c2, 
                        ref_5.student_id as c3, 
                        ref_6.ttt as c4, 
                        ref_5.student_id as c5, 
                        ref_6.student_id4 as c6, 
                        ref_4.student_id2 as c7, 
                        (select student_id2 from students)
                           as c8, 
                        ref_5.student_id2 as c9, 
                        ref_4.student_id as c10, 
                        ref_5.student_id3 as c11, 
                        82 as c12
                      from 
                        students3 as ref_6
                      where ref_6.ttt *
-- 200747796
 ref_6.xxxxxxxx))
              on (ref_3.student_id3 = ref_4.student_id )
            right join students3 as ref_7
            on (ref_3.student_id2 /
-- 1784639529
 ref_2.xxxxxxxx)
          on (ref_2.xxxxxxxx &&
-- 1255179497
 ref_1.ttt)
      where (((1=1)) 
          and (ref_4.student_id OR
-- 309198987
 ref_1.xxxxxxxx)) 
        or (ref_2.xxxxxxxx LIKE
-- 1402961682
 VALUES
-- 962564682
(
            ref_4.student_id3))) as subq_0
where EXISTS (
  select  
      subq_0.c3 as c0, 
      case when (select xxxxxxxx from students3)
             ||
-- 1910300925
 subq_0.c2 then subq_0.c0 else subq_0.c0 end
         as c1, 
      subq_1.c2 as c2, 
      subq_1.c3 as c3, 
      subq_0.c3 as c4, 
      subq_1.c3 as c5, 
      subq_0.c2 as c6, 
      subq_0.c2 as c7, 
      NOT
-- 1751062934
(
        (select xxxxxxxx from students3)
          ) as c8, 
      subq_1.c1 as c9, 
      subq_1.c3 as c10, 
      3 as c11, 
      subq_0.c2 as c12, 
      subq_0.c2 as c13, 
      JSON_ARRAY
-- 1199311796
(
        subq_0.c1,
        (select ttt from students3)
          ) as c14
    from 
      (select  
            ref_8.student_id2 as c0, 
            subq_0.c2 as c1, 
            subq_0.c3 as c2, 
            9 as c3, 
            subq_0.c3 as c4, 
            ref_8.student_id2 as c5
          from 
            students as ref_8
          where subq_0.c0 is NULL) as subq_1
    where ((1<>1)) 
      or (subq_0.c2 AND
-- 1498617647
 case when subq_1.c1 MOD
-- 564325578
 subq_0.c3 then subq_1.c1 else subq_1.c1 end
          ))