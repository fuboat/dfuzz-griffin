select  
  subq_0.c0 as c0, 
  subq_0.c0 as c1, 
  (select student_id from students)
     as c2, 
  subq_0.c0 as c3, 
  nullif(subq_0.c0,
    subq_0.c0) as c4, 
  subq_0.c0 as c5, 
  subq_0.c0 as c6, 
  subq_0.c0 as c7, 
  subq_0.c0 as c8, 
  subq_0.c0 as c9, 
  subq_0.c0 as c10, 
  subq_0.c0 as c11, 
  subq_0.c0 as c12, 
  subq_0.c0 as c13, 
  subq_0.c0 as c14, 
  subq_0.c0 as c15, 
  subq_0.c0 as c16
from 
  (select  
        ref_0.student_id2 as c0
      from 
        students as ref_0
      where (1=1)) as subq_0
where EXISTS (
  select  
      subq_0.c0 as c0, 
      subq_2.c0 as c1, 
      subq_2.c0 as c2, 
      85 as c3, 
      subq_2.c0 as c4, 
      subq_1.c11 as c5, 
      subq_2.c0 as c6, 
      subq_2.c0 as c7, 
      AES_ENCRYPT
-- 616131635
(
        null,
        subq_1.c4) as c8, 
      subq_1.c4 as c9
    from 
      (select  
              ref_1.xxxxxxxx as c0, 
              ref_2.student_id as c1, 
              37 as c2, 
              subq_0.c0 as c3, 
              subq_0.c0 as c4, 
              64 as c5, 
              ref_2.student_id3 as c6, 
              ref_2.student_id3 as c7, 
              ref_1.student_id4 as c8, 
              ref_1.xxxxxxxx as c9, 
              ref_1.xxxxxxxx as c10, 
              subq_0.c0 as c11
            from 
              students3 as ref_1
                inner join students as ref_2
                on ((select student_id3 from students)
                       is NULL)
            where ref_1.xxxxxxxx %
-- 613418791
 ref_1.xxxxxxxx) as subq_1
        right join (select  
              subq_0.c0 as c0
            from 
              students3 as ref_3
            where (1<>1)) as subq_2
        on (subq_1.c7 = subq_2.c0 )
    where subq_1.c5 =
-- 1724694082
 VALUES
-- 603313082
(
        subq_1.c10))