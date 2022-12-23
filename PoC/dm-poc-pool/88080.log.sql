WITH 
jennifer_0 AS (select  
    LPAD
-- 635558992
(
      cast(subq_0.c4 as TEXT),
      cast(subq_0.c11 as INT)) as c0
  from 
    (select  
          ref_0.xxxxxxxx as c0, 
          ref_0.xxxxxxxx as c1, 
          ref_0.xxxxxxxx as c2, 
          ISDATE
-- 897786574
(
            cast(78 as INT)) as c3, 
          ref_0.xxxxxxxx as c4, 
          ref_0.xxxxxxxx as c5, 
          ref_0.xxxxxxxx as c6, 
          ref_0.xxxxxxxx as c7, 
          ref_0.xxxxxxxx as c8, 
          ref_0.xxxxxxxx as c9, 
          ref_0.xxxxxxxx as c10, 
          (select student_id2 from students)
             as c11, 
          ref_0.xxxxxxxx as c12, 
          ref_0.xxxxxxxx as c13, 
          ref_0.xxxxxxxx as c14, 
          ref_0.xxxxxxxx as c15, 
          ref_0.xxxxxxxx as c16, 
          case when 91 >=
-- 1449667877
 41 then ref_0.xxxxxxxx else ref_0.xxxxxxxx end
             as c17, 
          ref_0.xxxxxxxx as c18, 
          ref_0.xxxxxxxx as c19, 
          ref_0.xxxxxxxx as c20
        from 
          students3 as ref_0
        where (1<>1)) as subq_0
  where (subq_0.c11 LIKE
-- 1191339885
 subq_0.c3) 
    and (subq_0.c4 LIKE
-- 1009968996
 subq_0.c15)), 

jennifer_1 AS (select  
    subq_1.c1 as c0, 
    FLOOR
-- 1960607211
(
      cast(74 as INT)) as c1, 
    subq_1.c0 as c2, 
    subq_1.c1 as c3, 
    subq_1.c0 as c4
  from 
    (select  
          case when ((38 <
-- 427840028
 (select student_id from students)
                    ) 
                or ((ref_1.student_id <=
-- 398386545
 ref_1.student_id3) 
                  and (ref_1.student_id2 LIKE
-- 1191339885
 ref_1.student_id2))) 
              or (EXISTS (
                select  
                    ref_1.student_id3 as c0, 
                    (select xxxxxxxx from students3)
                       as c1, 
                    ref_1.student_id2 as c2
                  from 
                    students3 as ref_2
                  where ref_1.student_id2 LIKE
-- 1191339885
 ref_1.student_id)) then 22 else 22 end
             as c0, 
          ref_1.student_id3 as c1
        from 
          students as ref_1
        where EXISTS (
          select  
              68 as c0
            from 
              students as ref_3
                inner join students3 as ref_4
                on ((1<>1))
            where (ref_1.student_id3 is not NULL) 
              and ((select student_id from students)
                   is not NULL))) as subq_1
  where ((select xxxxxxxx from students3)
         is NULL) 
    and (EXISTS (
      select  
          ref_5.xxxxxxxx as c0, 
          subq_1.c0 as c1, 
          subq_1.c1 as c2, 
          subq_1.c0 as c3, 
          subq_1.c1 as c4, 
          76 as c5, 
          51 as c6, 
          subq_1.c0 as c7, 
          case when subq_1.c1 =
-- 882857544
 subq_1.c1 then 16 else 16 end
             as c8, 
          ref_5.xxxxxxxx as c9, 
          subq_1.c1 as c10
        from 
          students3 as ref_5
        where (1<>1)))), 

jennifer_2 AS (select  
    ref_6.student_id3 as c0
  from 
    students as ref_6
  where (select student_id from students)
       <=
-- 398386545
 case when ((1<>1)) 
        and (ref_6.student_id >
-- 1687063770
 case when (ref_6.student_id2 is not NULL) 
              or (ref_6.student_id2 <
-- 427840028
 ref_6.student_id2) then ref_6.student_id3 else ref_6.student_id3 end
            ) then ref_6.student_id2 else ref_6.student_id2 end
      )
select  
    subq_2.c0 as c0, 
    ref_8.c1 as c1, 
    ref_8.c3 as c2, 
    subq_2.c1 as c3
  from 
    (select  
            ref_7.c2 as c0, 
            ref_7.c4 as c1, 
            ref_7.c2 as c2
          from 
            jennifer_1 as ref_7
          where (ref_7.c1 >
-- 1687063770
 56) 
            and ((ref_7.c1 =
-- 882857544
 ref_7.c1) 
              and (((ref_7.c2 =
-- 882857544
 ref_7.c1) 
                  and (ref_7.c4 is NULL)) 
                and ((1<>1))))) as subq_2
      inner join jennifer_1 as ref_8
      on ((((1<>1)) 
            and (ref_8.c4 >=
-- 1449667877
 ref_8.c0)) 
          or (ref_8.c3 !=
-- 1307267861
 subq_2.c1))
  where ref_8.c4 >=
-- 1449667877
 ref_8.c3
